/* The bot's driver: follows the course's racing line (a CPU car's lap, tools/bot_lines.py) with the
 * pad, as a player would. Each tick: find the line's point nearest the car (searched a little behind
 * and ahead of the last), steer at a point further on (further the faster the car goes) with LEFT or
 * RIGHT outside a dead band, and hold the gas unless the car is faster than the target a little ahead,
 * then coast, or brake when well over it. The target is the CPU car's speed where it slows below its
 * cruising speed (a corner), else none, under the learnt caps below.
 *
 * Speed is learnt: the course's line is cut into SECTIONS, each with a speed cap that starts out of
 * reach. When the car runs wide of the line (more than WIDE across it, to the outside of the bend) at
 * speed, the cap of the
 * stretch it braked for, LEARN_BACK points earlier, comes down by LEARN_STEP; the caps last the race
 * and the races after on the same course, so each lap is driven with what the last ones taught.
 *
 * Passing (PASSING): a car on the line ahead (within PASS_AHEAD along it and PASS_WIDE across) moves the point
 * steered at sideways, to the side away from it, by up to PASS_OFFSET; the side is kept while any car
 * stays in the way, and the offset eases back once the way is clear. The cars are the drone table
 * (060FC000, 0x200 bytes a slot, x and z at +0 and +8; slots 10-29 hold cars), which lists the
 * player's car too: a slot within a unit of it is skipped. */
#include "bot.h"

#define DEAD        300                 /* 65536ths of a turn: about 1.6 degrees */
#define SPEED_PCT   105                 /* of the line's speed */
#define COAST_OVER  5                   /* km/h over the target: no gas */
#define BRAKE_OVER  20                  /* km/h over the target: brake */

#define CAP_START   400                 /* km/h: no cap */
#define WIDE        (5 * UNIT)
#define LEARN_BACK  20                  /* points: about 0.7 s */
#define LEARN_STEP  3                   /* km/h a tick spent wide */
#define LOOK_BASE   6
#define LOOK_KMH    30                  /* a point further for every LOOK_KMH km/h */
#define PASSING     0

#define DRONES      0x060FC000
#define DRONE_SLOT  0x200
#define UNIT        16                  /* distances below are in 16ths of a unit */
#define PASS_AHEAD  (28 * UNIT)
#define PASS_WIDE   (3 * UNIT)
#define PASS_OFFSET (4 * UNIT)
#define PASS_EASE   (UNIT / 4)          /* a tick */

static int idx = -1, offset, side;
static int scan_at, scan_best, scan_bd = 0x7FFFFFFF;     /* the whole-line search, below */
static short caps[5][SECTIONS];
static unsigned char caps_set;

void drive_reset(void)
{
    int c, k;

    idx = -1;
    offset = side = 0;
    scan_at = 0;
    scan_bd = 0x7FFFFFFF;
    if (!caps_set) {
        for (c = 0; c < 5; c++)
            for (k = 0; k < SECTIONS; k++)
                caps[c][k] = CAP_START;
        caps_set = 1;
    }
}

static int section(const struct line *l, int k)
{
    return ((k % l->n + l->n) % l->n) * SECTIONS / l->n;
}

/* the angle of (dx, dz) from +z towards +x, in 65536ths of a turn */
static int angle16(int dx, int dz)
{
    int ax = dx < 0 ? -dx : dx, az = dz < 0 ? -dz : dz, r, i, f, a;

    while (ax > 0x7FFF || az > 0x7FFF) {
        ax >>= 1;
        az >>= 1;
    }
    if (ax <= az) {
        if (!az)
            return 0;
        r = (ax << 12) / az;
        i = r >> 6;
        f = r & 63;
        a = atan_table[i] + (((atan_table[i + (i < 64)] - atan_table[i]) * f) >> 6);
    } else {
        r = (az << 12) / ax;
        i = r >> 6;
        f = r & 63;
        a = 16384 - (atan_table[i] + (((atan_table[i + (i < 64)] - atan_table[i]) * f) >> 6));
    }
    if (dz >= 0)
        return dx >= 0 ? a : 65536 - a;
    return dx >= 0 ? 32768 - a : 32768 + a;
}

static int isqrt(int v)
{
    int r = 0, b = 1 << 30;

    while (b > v)
        b >>= 2;
    while (b) {
        if (v >= r + b) {
            v -= r + b;
            r = (r >> 1) + b;
        } else {
            r >>= 1;
        }
        b >>= 2;
    }
    return r;
}

static int dist2(const struct line *l, int k, int x, int z)
{
    int dx = (l->x[k] - x) >> 13, dz = (l->z[k] - z) >> 13;
    return dx * dx + dz * dz;
}

/* the line's point nearest the car: searched a little behind and ahead of the last one, or the
   whole line when there's no last one or that search finds nothing within LOST (the car placed
   anew, or off the line far enough to lose it) */
#define LOST (12 * 8)                   /* in the 8ths of a unit dist2 works in */

static int nearest_in(const struct line *l, int x, int z, int from, int to, int *bd)
{
    int best = 0, k, d;

    *bd = 0x7FFFFFFF;
    for (k = from; k < to; k++) {
        int j = (k + l->n) % l->n;
        d = dist2(l, j, x, z);
        if (d < *bd) {
            *bd = d;
            best = j;
        }
    }
    return best;
}

/* the whole line, a slice a tick: the bot runs in the kernel's VBlank work, where a long tick
   upsets the game (a whole-line search every tick while the car waited to be placed left the race
   setup reading player 2's port as empty, and the car took the analog pad's inputs) */
#define SLICE 128

static int nearest(const struct line *l, int x, int z)
{
    int bd, best = -1, b;

    if (idx >= 0) {
        best = nearest_in(l, x, z, idx - 8, idx + 48, &bd);
        if (bd <= LOST * LOST) {
            scan_at = 0;
            scan_bd = 0x7FFFFFFF;
            return best;
        }
    }
    b = nearest_in(l, x, z, scan_at, scan_at + SLICE, &bd);
    if (bd < scan_bd) {
        scan_bd = bd;
        scan_best = b;
    }
    scan_at += SLICE;
    if (scan_at >= l->n) {              /* a whole pass: take the best it found */
        best = scan_best;
        scan_at = 0;
        scan_bd = 0x7FFFFFFF;
    }
    return best >= 0 ? best : (idx >= 0 ? idx : scan_best);
}

/* the side to pass on: -1 left, 1 right, 0 the way is clear. (tx, tz) is the line's direction, len
   its length, both in 16ths of a unit */
static int blocked(int x, int z, int tx, int tz, int len)
{
    int k, best = PASS_AHEAD, lat_best = 0, found = 0;

    for (k = 10; k < 30; k++) {
        int dx = (S32(DRONES + k * DRONE_SLOT) - x) >> 12;
        int dz = (S32(DRONES + k * DRONE_SLOT + 8) - z) >> 12;
        int along, lat;

        if (dx * dx + dz * dz < UNIT * UNIT)
            continue;                   /* the player's own car */
        along = (dx * tx + dz * tz) / len;
        lat = (dx * tz - dz * tx) / len - offset;
        if (along > UNIT && along < best && lat > -PASS_WIDE && lat < PASS_WIDE) {
            best = along;
            lat_best = lat;
            found = 1;
        }
    }
    if (!found)
        return 0;
    if (side)
        return side;
    return lat_best >= 0 ? -1 : 1;
}

unsigned short drive(int course, struct tlm_rec *r)
{
    const struct line *l = &lines[course];
    const volatile struct settings *set = (const volatile struct settings *)SETTINGS_AT;
    int x = CAR_X, z = CAR_Z, kmh = CAR_KMH, t, err, target, tx, tz, len, px, pz, lat = 0, cap, right;
    int set_on, sec, aim;
    unsigned short b = 0;

    if (l->n == 0)
        return B_GAS;
    set_on = set->magic == SETTINGS_MAGIC && set->course == course;
    idx = nearest(l, x, z);
    sec = section(l, idx);
    t = idx + LOOK_BASE + kmh / LOOK_KMH + (set_on ? set->at[sec].ahead : 0);
    t = (t % l->n + l->n) % l->n;

    tx = (l->x[(idx + 4) % l->n] - l->x[idx]) >> 12;
    tz = (l->z[(idx + 4) % l->n] - l->z[idx]) >> 12;
    len = isqrt(tx * tx + tz * tz);
    if (len) {
        int dx = (x - l->x[idx]) >> 12, dz = (z - l->z[idx]) >> 12;
        lat = (dx * tz - dz * tx) / len;
        if (PASSING) {
            side = blocked(x, z, tx, tz, len);
            if (side && offset * side < PASS_OFFSET)
                offset += side * PASS_EASE;
            else if (!side && offset)
                offset -= offset > 0 ? PASS_EASE : -PASS_EASE;
        }
    }
    aim = offset + (set_on ? set->at[sec].across * UNIT / 4 : 0);
    /* running wide, to the outside of the bend, at speed: the stretch before it gets a lower cap
       (not with settings from the optimizer, which decide the speeds themselves). The line bends
       right when its direction further on, (ux, uz), points right of (tx, tz) */
    {
        int ux = (l->x[(idx + 12) % l->n] - l->x[(idx + 8) % l->n]) >> 12;
        int uz = (l->z[(idx + 12) % l->n] - l->z[(idx + 8) % l->n]) >> 12;
        right = ux * tz - uz * tx > 0;
    }
    if (!set_on && kmh > 150 && (right ? lat - aim < -WIDE : lat - aim > WIDE)) {
        short *c = &caps[course][section(l, idx - LEARN_BACK)];
        if (*c > kmh - 10)
            *c = kmh - 10;
        *c -= LEARN_STEP;
    }
    /* the point steered at, moved across by the aim (right of the line is (tz, -tx)) */
    px = l->x[t] + (len ? ((tz * aim / len) << 12) : 0);
    pz = l->z[t] - (len ? ((tx * aim / len) << 12) : 0);

    err = (short)(angle16(px - x, pz - z) + CAR_YAW);
    if (err > DEAD)
        b |= B_RIGHT;
    else if (err < -DEAD)
        b |= B_LEFT;
    t = idx + 10 + kmh / 20;
    /* the CPU car's speed where it slows for a corner; flat out where it cruises; or the setting */
    target = l->kmh[t % l->n] < l->top * 93 / 100 ? l->kmh[t % l->n] * SPEED_PCT / 100 : CAP_START;
    if (set_on && set->at[section(l, t)].kmh > 0)
        target = set->at[section(l, t)].kmh;
    cap = caps[course][section(l, t)];
    if (!set_on && target > cap)
        target = cap;
    if (kmh > target + BRAKE_OVER)
        b |= B_BRAKE;
    else if (kmh <= target + COAST_OVER)
        b |= B_GAS;
    r->idx = idx;
    r->err = err;
    r->target = target;
    r->lat = lat;
    return b;
}
