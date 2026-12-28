/* Ultimate, arcade_ai: ours, not in CCE.
 * The computer's cars take notice of the player and of each other, as in Sega's arcade game (Model 2,
 * 1994). docs/arcade_ai.md has the arcade's own code, with addresses, and what was left out.
 *
 * CCE's cars follow a path, each in its lane and at its speed, and never look at the player. Once a tick,
 * before CCE's code moves them, this:
 * - follows the player's car along the computer cars' path, for its lane and its place in the race;
 * - gives each car the speed it wants: the path's there, its own share of it, and more or less by how far it
 *   is behind or ahead of the player (arcade_ai);
 * - lets a car that was hit slide on (arcade_shoved);
 * - picks a lane for the cars within 32 m of the player (pick_lane);
 * - lets one of the slow cars ahead of the player spin now and then (arcade_ai).
 * CCE's own code still changes the lanes, moves the cars and works out their contacts; arcade_contact and
 * arcade_player_contact say when one of those is hard enough for a spin or a flip.
 *
 * One player's races with DIFFICULTY at ARCADE only; at the other three CCE's cars are as they were. In a linked
 * race each console works out every car by itself, and the arcade leaves its cars' lanes alone too when
 * consoles are linked (0x129F4), so there CCE's cars are as they were. Everything here comes from the race's own state, so a replay should go as the race did.
 * Only how a hit car is drawn (lean_cars) is for every race with computer's cars, linked ones too.
 *
 * tools/build_race.py compiles this into build/race/arcade_ai.s, which race.s includes. */

/* Among the variables that stand apart (src/race/race.ld): the race program has no room to spare. Nothing clears them. */
#define FAR __attribute__((section(".bss.far")))

typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;

#define FIXED(x) ((s32)((x) * 65536.0))

/* A computer's car, 256 bytes. The fields from +0xE0 on are ours: CCE uses nothing past +0xC3. */
typedef struct {
    s32 x, y, z;                /* +0x00, metres, 16.16 */
    s16 pitch;                  /* +0x0C */
    s16 yaw;                    /* +0x0E */
    s16 roll;                   /* +0x10 */
    u8 pad12[0x48 - 0x12];
    s32 speed;                  /* +0x48, km/h, 16.16 */
    s32 across;                 /* +0x4C, metres from the path's middle, 16.16 */
    u8 pad50[0x60 - 0x50];
    s32 along;                  /* +0x60, how far from its point to the next, 0 to 1 */
    u8 pad64[0x78 - 0x64];
    s32 gains;                  /* +0x78, how fast it gains speed, by CCE's table of km/h, 16.16 */
    u8 pad7c[0x80 - 0x7C];
    s16 point;                  /* +0x80 */
    s16 points;                 /* +0x82 */
    void *next;                 /* +0x84, the next car */
    u8 pad88[0x8C - 0x88];
    s32 in_wall;                /* +0x8C, a bit for each wheel */
    u8 pad90[0x94 - 0x90];
    s8 waiting;                 /* +0x94 */
    s8 lap;                     /* +0x95 */
    s8 spin, flip;              /* +0x96, ticks left */
    s16 detail;                 /* +0x98, the level in the high byte */
    u8 pad9a[0x9E - 0x9A];
    u8 number;                  /* +0x9E */
    s8 finished;                /* +0x9F */
    u8 pada0[0xAC - 0xA0];
    s32 change_step;            /* +0xAC, a lane change's metres a tick */
    u8 padb0[0xC2 - 0xB0];
    u8 change_ticks;            /* +0xC2, its ticks left */
    u8 padc3;
    u8 slowed;                  /* +0xC4, ours: ticks a spin still takes speed from it */
    u8 hit;                     /* +0xC5, ours: 1 once a contact has changed its yaw in this tick, 2 while its yaw is lean_cars' */
    s16 lean, lean_to;          /* +0xC6, ours: how far a hit has turned it from the way it drives, and how far it is to go */
    s16 way;                    /* +0xCA, ours: the way it drives, its yaw before the tick's contacts */
    s16 kept;                   /* +0xCC, ours: its yaw after them, while its yaw is lean_cars' */
    s16 kept_pitch, kept_roll;  /* +0xCE, ours: the same for those */
    s16 tilt_yaw;               /* +0xD2, ours: its yaw before its step, which ai_on_ground measures the ground under its wheels at */
    u8 lean_ticks;              /* +0xD4, ours: ticks left since a hit, as shoved, in every race */
    u8 padd5[0xE0 - 0xD5];
    s16 catch_up;               /* +0xE0, km/h to add to the speed it wants, 8.8 */
    u8 avoiding;                /* +0xE2, the car it is going round: its number + 1, 255 the player, 0 none */
    u8 on_grass;                /* +0xE3, a wheel is: ai_on_ground says so, near the player only */
    u8 arcade_ai[16];           /* +0xE4, the first car's: ARCADE_AI */
    s16 wanted;                 /* +0xF4, km/h, 1/64: ai_speed_step takes it and sets it to 0 */
    s16 shove_x, shove_z;       /* +0xF6, what the next tick of a shove moves it by, metres, 1/4096 */
    u8 shoved;                  /* +0xFA, the shove's ticks left */
    u8 lane_ticks;              /* +0xFB, how long it keeps to lane_to; then it goes back to its racing line */
    s16 lane_to;                /* +0xFC, a place across the path, metres, 8.8 */
    s16 lane_step;              /* +0xFE, metres a tick it moves sideways, 1/4096 */
} Car;

/* A point of the path, 24 bytes */
typedef struct {
    s32 x, y, z;
    s16 pitch, roll;
    u16 flags, width;           /* width: metres to each side, 8.8 */
    s16 yaw, pad;
} Point;

/* The player's car */
#define PLAYER CARS
#define PLAYER_X PLAYER[0]
#define PLAYER_Z PLAYER[2]
#define PLAYER_CAR ((Car *)CARS)
#define SPEED (0x24 / 4)                    /* PLAYER[SPEED], metres a tick */
#define PLAYER_KMH PLAYER[0x34 / 4]
#define HEADING (0x3C / 4)
#define PLAYER_TRAVEL PLAYER[0x38 / 4]      /* the way it goes, as a car's yaw */
#define PLAYER_SPIN_OUT PLAYER[0xB0 / 4]
#define PLAYER_FLIP PLAYER[0xB4 / 4]
#define PLAYER_SPINS 0x30000000
#define PLAYER_FLIPS 0x800
#define PLAYER_EVENTS PLAYER[0x30 / 4]
#define PLAYER_IMPACT_SIDES PLAYER[0x128 / 4]

extern s32 CARS[] asm("CARS");    /* longs: gcc reads bytes one by one */
extern Car *AI_CARS_FIRST asm("AI_CARS_FIRST");
extern s8 AI_CAR_COUNT asm("AI_CAR_COUNT"), AI_CARS_DONE asm("AI_CARS_DONE");
extern u8 AI_CARS_ORDER[] asm("AI_CARS_ORDER");
extern const Point *AI_PATH_1 asm("AI_PATH_1");
extern s8 COURSE asm("COURSE");
extern s8 IS_ATTRACT asm("IS_ATTRACT");
extern s32 sine(s32) asm("sine"), cosine(s32) asm("cosine");
extern void arcade_start_spin(Car *, s32 side) asm("arcade_start_spin");
extern void arcade_start_flip(Car *) asm("arcade_start_flip");
extern void arcade_shove(Car *, s32 x, s32 z) asm("arcade_shove");

#include "arcade_speeds.h"

/* Where the player is on the computer cars' path. It stands in the first car's record, past what a car uses there;
 * ai_cars_place clears it with the cars at a race's start. */
extern struct {
    s16 point, lap;
    s32 across;                 /* as a car's */
    s32 yaw;                    /* the path's there */
    u8 spin_wait;               /* ticks before another car may spin ahead of the player */
    u8 in_view;                 /* how many cars the player had in view last tick */
    s8 found;                   /* 1 once the player's point has been looked for */
    s8 ahead;                   /* how many cars were ahead of the player last tick */
    u8 pad[0x100 - 16];
    u8 crash_wait;              /* in the second car's record: ticks before a contact may crash the player again */
    u8 stepped;                 /* unlean_cars has run since lean_cars: the cars have moved, or are about to */
    s32 heading;                /* the player's before this tick's contacts */
    s32 speed;                  /* and speed, metres a tick */
    s32 change;                 /* what the hardest of them does to it */
    u8 pad2[0x200 - 0x100 - 16];
    s32 hardest;                /* in the third car's: how hard that one is, -1 for none this tick */
    s32 slide_x, slide_z;       /* what the next tick of a hit slides the player by, metres */
    u8 slide_ticks;             /* and how many are left */
} ARCADE_AI asm("ARCADE_AI");

/* A car near the player, or the player, in the order they run */
typedef struct {
    Car *car;                   /* the player's has x and z in the same places */
    s32 ahead;                  /* metres ahead of the player, 16.16 */
} Near;

#define NEAR_MOST 17
#define NEAR FIXED(52)          /* the 32 m the arcade looks at, and the 20 m its cars look ahead */
#define LANE FIXED(3)           /* the arcade's lanes are 3 m apart */
#define TICKS(x) ((x) * 30 / 58)        /* the arcade's ticks, 57.5 a second, in ours */

/* Metres between two points of each course's path, in the arcade's segments of 8 m, 4.4 */
static const u8 spacing[5] = {24, 25, 45, 44, 31};
/* Segments to the player that count for the catch-up, ahead of the player and behind (0x230DE8). The more cars
 * the player has in view, the less of it there is, so that a pack comes apart: the arcade's 0x8298, 0x95A0. */
static const s8 limits[6][2] = {{-63, 63}, {-32, 32}, {-16, 8}, {-8, 2}, {-2, 0}, {0, 0}};
/* Cars in view to a step of the limits: the arcade's 4 on Three Seven and Dinosaur Canyon (0x8410), 2 on
 * Sea-Side. The arcade hasn't got the last two. */
static const u8 view_step[5] = {4, 4, 2, 2, 2};
#define VIEW FIXED(256)         /* how far ahead a car counts as in view */
/* km/h to add by place: the car just ahead of the player, the player, the six behind (0x230DB6) */
static const s8 by_place[8] = {8, 0, 8, 2, -8, -8, -8, -6};

static inline s32 multiply(s32 a, s32 b)
{
    return (s32)(((long long)a * b) >> 16);
}

static inline s32 absolute(s32 a)
{
    return a < 0 ? -a : a;
}

static inline s32 clamp(s32 a, s32 low, s32 high)
{
    return a < low ? low : a > high ? high : a;
}

/* Near enough: 3% under to 7% over */
static s32 __attribute__((noinline)) distance(s32 x, s32 z)
{
    s32 t;
    x = absolute(x);
    z = absolute(z);
    if (x < z) {
        t = x;
        x = z;
        z = t;
    }
    t = x - (x >> 3) + (z >> 1);
    return t > x ? t : x;
}

#define GAINS_MOST 307          /* CCE's quickest car: above what arcade_speed asks at any speed */

/* What each car's path speed is multiplied by: its own speed and its line's share, set when the race begins */
static FAR u32 own_share[39];

/* The cars in the order they lie along the lap, whichever lap they are on: touch_far keeps it */
static FAR u8 along_lap[39];

/* Finds the player's point and how far across the path the car is */
static void follow_player(s32 points)
{
    const Point *path = AI_PATH_1, *p;
    s32 i = ARCADE_AI.point, tries, d, dx, dz;

    if (!ARCADE_AI.found) {
        /* the nearest point; the lap that puts the player closest to the last car */
        Car *last = AI_CARS_FIRST + AI_CARS_ORDER[AI_CARS_DONE + AI_CAR_COUNT - 1];
        s32 best = 0x7FFFFFFF, k;
        for (k = 0; k < points; k++) {
            d = distance(PLAYER_X - path[k].x, PLAYER_Z - path[k].z);
            if (d < best) {
                best = d;
                i = k;
            }
        }
        d = i - last->point;
        ARCADE_AI.lap = last->lap - (d > points / 2) + (d < -points / 2);
        for (k = 0; COURSE < 3 && k < AI_CAR_COUNT; k++)
            AI_CARS_FIRST[k].gains = GAINS_MOST;
        for (k = 0; k < AI_CAR_COUNT; k++)
            along_lap[k] = k;
        for (k = 0; k < AI_CAR_COUNT; k++)
            own_share[k] = COURSE < 3 ? grid_speeds[k] * path_shares[COURSE][grid_path[k]] : other_speeds[COURSE - 3][k] * 32768;
        ARCADE_AI.found = 1;
    }
    for (tries = 4; tries; tries--) {
        p = path + i;           /* after the last point the path has its first again */
        dx = (p[1].x - p->x) >> 4;
        dz = (p[1].z - p->z) >> 4;
        d = multiply(PLAYER_X - p->x, dx) + multiply(PLAYER_Z - p->z, dz);
        if (d < 0) {
            if (--i < 0) {
                i = points - 1;
                ARCADE_AI.lap--;
            }
        } else if (d >= multiply(dx, dx << 4) + multiply(dz, dz << 4)) {
            if (++i >= points) {
                i = 0;
                ARCADE_AI.lap++;
            }
        } else
            break;
    }
    ARCADE_AI.point = i;
    p = path + i;
    d = p->yaw + ((s16)(p[1].yaw - p->yaw) >> 1);
    ARCADE_AI.yaw = d;
    ARCADE_AI.across = multiply(PLAYER_X - p->x, cosine(d)) + multiply(PLAYER_Z - p->z, sine(d));
}

/* Metres between two cars */
static s32 apart(Car *a, Car *b)
{
    return distance(a->x - b->x, a->z - b->z);
}

/* Metres from the path's middle as the arcade counts its lanes, the other way from CCE */
static s32 lane(Car *car)
{
    return -(car == PLAYER_CAR ? ARCADE_AI.across : car->across);
}

/* The arcade's: 0 its four slow cars, 1 or 2 the others */
static s32 class_of(Car *car)
{
    s32 number = car - AI_CARS_FIRST;
    if (COURSE >= 3)            /* there the grid's slow cars are its last ones */
        return number < 4 ? 0 : number < 12 ? 1 : 2;
    return grid_class[number];
}

static s32 kmh(Car *car)
{
    return car == PLAYER_CAR ? PLAYER_KMH : car->speed >> 16;
}

/* The arcade's 0x13EB0: goes round the car it was going round while that is within 6 m, else the car
 * ahead if it is within 20 m and two lanes. NOWHERE: nothing to go round. */
#define NOWHERE ((s32)0x80000000)
static s32 go_round(Car *me, Car *ahead)
{
    s32 number = me->avoiding, to;
    Car *other = number == 255 ? PLAYER_CAR : AI_CARS_FIRST + number - 1;

    if (!number || apart(other, me) > FIXED(6)) {
        me->avoiding = 0;
        other = ahead;
        if (!other || apart(other, me) > FIXED(20))
            return NOWHERE;
    }
    to = lane(other);
    if (absolute(to - lane(me)) > 2 * LANE)
        return NOWHERE;
    me->avoiding = other == PLAYER_CAR ? 255 : other - AI_CARS_FIRST + 1;
    return to > 0 ? -2 * LANE : to + 2 * LANE;
}

/* The arcade's 0x13CCC: where across the road a car near the player wants to be. ahead: the next car in
 * front of it, or 0; from: its rank from the player, 1 for the nearest, below 0 for the ones behind. */
static s32 pick_lane(Car *me, Car *ahead, s32 from)
{
    s32 mine = lane(me), players = lane(PLAYER_CAR);

    if (class_of(me) == 0) {
        /* the slow ones spread out over the road: the nearest to its edge */
        s32 lanes = 9 - absolute(from);
        return players < mine ? players + (lanes + 1) * LANE : players - lanes * LANE;
    }
    if (from > 0 && apart(me, PLAYER_CAR) <= FIXED(8)) {
        if (PLAYER_KMH >= kmh(me))
            return mine;        /* it is being passed */
    } else if (from < 0 && from >= -2) {
        /* right behind the player: two lanes to the side */
        if (players < -LANE * 3 / 2 || players >= LANE * 5 / 2)
            mine = 0;
        return players > mine ? mine - 2 * LANE : players + 2 * LANE;
    } else {
        if (!ahead)
            return NOWHERE;
        if (kmh(ahead) >= kmh(me))      /* into its slipstream */
            return apart(ahead, me) <= FIXED(10) ? lane(ahead) : NOWHERE;
    }
    return go_round(me, ahead);
}

/* Gives a car a lane, as the arcade counts them, for the arcade's 224 ticks. The lane is kept inside the narrowest
 * place of the next LOOK points, so that no car is still out wide where the road narrows. */
#define LOOK 6
static void change_lane(Car *car, s32 to)
{
    s32 width = 0x7FFFFFFF, k, i = car->point;

    for (k = 0; k < LOOK; k++) {
        s32 here = AI_PATH_1[i].width;
        if (here < width)
            width = here;
        if (++i >= car->points)
            i = 0;
    }
    car->lane_to = clamp(-to >> 8, -width, width);
    car->lane_ticks = TICKS(224);
}

/* Where the car's own racing line stands in the tables at a point */
static s32 __attribute__((noinline)) on_line(Car *car, s32 point, s32 course)
{
    return lines_start[course] + (point >> 1) * lines_kept[course] + line_of[course][grid_path[car - AI_CARS_FIRST]];
}

/* The line there, metres from the path's middle, 1/8 */
static s32 racing_line(Car *car, s32 course)
{
    return racing_lines[on_line(car, car->point, course)];
}

/* The speed the car has on its line without catch-up, km/h, 1/64: the arcade gives each of the eight its own along the lap */
static s32 line_speed(Car *car, s32 course, u32 share)
{
    s32 next = car->point + (car->point & 1);
    u32 both;

    if (next == car->points)
        next = 0;
    both = line_speeds[on_line(car, car->point, course)] + line_speeds[on_line(car, next, course)] + 2 * SLOWEST_POINT;
    return both * share >> 17;
}

/* A tick of a car's move across the path to its lane or, when it has none, its racing line: the arcade's 0x140F0,
 * up to 10.8 m/s, in 16 ticks. CCE's ai_lane_change_step does the move. */
#define SIDEWAYS 1475           /* 0.36 m a tick, 1/4096 */
static void keep_lane(Car *car, s32 course)
{
    s32 to;

    if (car->lane_ticks) {
        car->lane_ticks--;
        to = car->lane_to << 4;
    } else if (course < 3)
        to = racing_line(car, course) << 9;
    else
        to = (grid_path[car - AI_CARS_FIRST] * 2 - 7) << 11;      /* no arcade course: 1 m apart */
    to = clamp((to - (car->across >> 4)) >> 2, -SIDEWAYS, SIDEWAYS) - car->lane_step;
    car->lane_step += clamp(to, -SIDEWAYS / 8, SIDEWAYS / 8);
    car->change_step = car->lane_step << 4;
    car->change_ticks = 1;
}

/* Where the arcade's cars are when the player gets to the start line, by their number: the arcade's segments ahead of
 * the player and, on Three Seven, the catch-up they have by then, km/h. There they come up to the line from 700 m
 * before it with the catch-up at work; CCE's cars start at the line, 95 m farther ahead, and with none. Measured in the
 * arcade's program in MAME. */
static const struct { u8 ahead; s8 catch_up; } start_three_seven[39] = {
    {5, -3}, {3, 3}, {8, -6}, {6, -6}, {12, -7}, {10, -7}, {16, -7}, {12, -7}, {17, -7}, {18, -18},
    {25, -7}, {22, -7}, {28, -25}, {25, -25}, {36, -26}, {32, -29}, {42, -43}, {33, -41}, {41, -50}, {44, -49},
    {52, -56}, {49, -56}, {59, -60}, {58, -60}, {67, -53}, {63, -53}, {74, -45}, {70, -42}, {64, -37}, {74, -38},
    {40, -37}, {43, -37}, {49, -37}, {51, -37}, {57, -37}, {59, -37}, {79, -37}, {75, -37}, {76, -37},
};
#define RUN_UP 68               /* points of the path the cars go before the race starts, all at one speed */
/* The other two courses' grid, the player at its end */
static const u8 start_grid[29] = {4, 4, 8, 8, 12, 12, 16, 16, 20, 20, 24, 24, 28, 28, 36, 36, 44, 44, 52, 52, 60, 60, 68, 68, 76, 76, 84, 88, 92};

/* The catch-up each car is going to, km/h: arcade_speed */
static FAR s8 aims[39];

/* Gives a car its place at the start, before ai_car_place_on_path. */
void arcade_grid(Car *) asm("arcade_grid");
void arcade_grid(Car *car)
{
    s32 number = car - AI_CARS_FIRST, at;

    aims[number] = 0;
    if (COURSE == 0)
        at = start_three_seven[number].ahead * FIXED(128 / 196.0);
    else if (COURSE == 1)
        at = start_grid[number] * FIXED(300 / 487.0) - FIXED(1.5);      /* the player starts that far before the line */
    else if (COURSE == 2) {
        at = start_grid[number] * FIXED(342 / 991.0) - FIXED(2.3);
        if (at < 0)
            at = 0;             /* the first two would stand 20 m before the line, a lap less */
    }
    else
        return;
    car->point = at >> 16;
    car->along = at & 0xFFFF;
    if (COURSE == 0) {
        aims[number] = start_three_seven[number].catch_up;
        car->catch_up = aims[number] << 8;
        car->across = racing_line(car, 0) << 13;
        car->point += 128 - RUN_UP;
    }
}

/* The arcade's speed of a car, two of its frames in a tick of ours (0x113C8, 0x11A68). path: what its path has here, km/h,
 * 1/64; aim: the catch-up for where it is now, km/h.
 * The catch-up goes to the aim it last took by 0.16 km/h a frame, and only a frame in which it's there already looks for a
 * new aim. In that frame the speed the car wants has no catch-up: it brakes, and takes several frames to gain that back. So
 * a car far behind, whose aim stays at the limit, runs at its path's speed.
 * The engine's pull less the drag at that speed: at 300 km/h a car gains 11 km/h a second, where CCE's gain up to 15.
 * A crash: the engine pulls on, and the car slides on at SLIDE_LOSS less a frame, for 128 frames from a spin's start, and for
 * a flip's first 63 and last 72 (0x11940, 0x163 of the car); SPIN_LOSS more while it turns (0x15FB0). CCE's own took
 * 2.94 km/h a tick to the end of a spin or a flip, down to a standstill. */
#define CATCH_UP_STEP 43        /* km/h, 8.8 */
#define BRAKES 96338            /* km/h, 16.16 */
#define SLIDE_LOSS 77071
#define SPIN_LOSS 17476
#define SPIN_TICKS 72           /* CCE's, which turn the car round once: the arcade does it in 45 of our ticks */
#define SLIDE_TICKS 60
#define CCES_LOSS 192669        /* what ai_spin_and_flip_step takes after this */
static void arcade_speed(Car *car, s8 *held, s32 path, s32 aim)
{
    s32 speed = car->speed, frame;
    s32 catch_up = car->catch_up, aimed = *held << 8, drag;
    u32 k = (u32)speed >> 18, pull;
    s32 loss = 0;

    if (k > 87)
        k = 87;
    pull = engine_pull[k];
    drag = engine_drag[k];
    if (car->spin) {
        if (car->spin >= SPIN_TICKS - 1)
            car->slowed = SLIDE_TICKS;
        else if (car->spin > 1 && (car->slowed & 7) < 5)
            car->spin--;
    }
    if (car->slowed) {
        car->slowed--;
        loss = SLIDE_LOSS;
    }
    if (car->flip > 56 || (car->flip && car->flip <= 34))
        loss = SLIDE_LOSS;
    for (frame = 0; frame < 2; frame++) {
        s32 wanted = path, more = aimed - catch_up, up;

        if (more) {
            catch_up += clamp(more, -CATCH_UP_STEP, CATCH_UP_STEP);
            wanted += catch_up >> 2;
        } else {
            *held = aim;
            aimed = aim << 8;
        }
        if (wanted < 40 * 64)
            wanted = 40 * 64;
        up = speed + (s32)(((u32)(wanted * pull) >> 16) - drag) * 8 - loss;
        wanted <<= 10;
        if (wanted < speed - BRAKES)
            wanted = speed - BRAKES;
        speed = up < wanted ? up : wanted;
        if (car->spin)
            speed -= SPIN_LOSS;
    }
    if (speed < 0)
        speed = 0;
    car->catch_up = catch_up;
    if (car->spin | car->flip)
        car->speed = speed + CCES_LOSS;
    car->wanted = (u32)(speed + 512) >> 10;     /* ai_speed_step goes there at once: it may gain and brake more than that */
}

s32 arcade_contact(Car *a, Car *b) asm("arcade_contact");
#define SPIN 0x8000

static s32 place_across(Car *car, s32 course)
{
    return (car->detail >> 8) > 1 ? car->across : racing_line(car, course) << 13;
}

/* In the arcade the 8 cars ahead of the player on the course and the 5 behind run into each other however far off they
 * are and whatever lap they are on, and no others do (0x1442C, 0x1454C, 0x15200). Its leaders lose some 50 m a race that
 * way, some of it on cars they lap. CCE looks only at pairs of cars near the player (detail 3 and up), by their shapes.
 * This takes the other pairs of those 13 by their places along and across the path. A car whose nose is in the next one's
 * tail hands it 0.8 of the speed it has over it, 0.55 when that one is spinning, and arcade_contact says whether they
 * crash. The two are pushed apart, and slide on as the arcade's do (0x15044, 0x15954), here all at once. Cars that are
 * farther into each other along the path than across it touch with their sides (0x14F14): in the arcade that takes or
 * gives 1 km/h (0x1535C), so here they pass. */
#define TOUCH_AHEAD 8
#define TOUCH_BEHIND 5
#define CAR_LENGTH FIXED(4.876)
#define CAR_WIDTH FIXED(1.706)
static const u16 reaches[3] = {CAR_LENGTH * 2 / 24, CAR_LENGTH * 2 / 25, CAR_LENGTH * 2 / 45};    /* in points of the path: spacing */
#define SLIDE FIXED(4 * 0.00434)        /* metres each slides for a km/h between them */
#define LEANS 2                 /* car->hit: see lean_cars */
static inline void unlean(Car *car)
{
    if (car->hit == LEANS) {
        car->yaw = car->kept;
        car->pitch = car->kept_pitch;
        car->roll = car->kept_roll;
        car->hit = 0;
    }
}

static void push_along(Car *car, s32 metres)
{
    unlean(car);
    car->x -= multiply(metres, sine(car->yaw));
    car->z += multiply(metres, cosine(car->yaw));
}

static void touch_far(s32 count, s32 points, s32 course)
{
    s32 at[39], k, i, reach = reaches[course], here = ARCADE_AI.point << 16, from = 0, pairs;

    for (k = 0; k < count; k++) {
        s32 number = along_lap[k], mine = (AI_CARS_FIRST[number].point << 16) + AI_CARS_FIRST[number].along;
        for (i = k; i > 0 && at[i - 1] > mine; i--) {
            at[i] = at[i - 1];
            along_lap[i] = along_lap[i - 1];
        }
        at[i] = mine;
        along_lap[i] = number;
        from += mine < here;
    }
    /* from the fifth car behind: each with the ones ahead of it, up to the eighth */
    k = from - TOUCH_BEHIND;
    if (k < 0)
        k += count;
    for (pairs = TOUCH_AHEAD + TOUCH_BEHIND - 1; pairs; pairs--, k = k + 1 == count ? 0 : k + 1) {
        Car *rear = AI_CARS_FIRST + along_lap[k], *front;
        s32 limit = at[k] + reach, closing, overlap, beside, tries, what;

        for (i = k, tries = pairs; tries; tries--) {
            if (++i == count) {
                i = 0;
                limit -= points << 16;
            }
            if (at[i] >= limit)
                break;
            front = AI_CARS_FIRST + along_lap[i];
            overlap = (limit - at[i]) * spacing[course] >> 1;       /* metres */
            if (overlap > CAR_WIDTH || (rear->detail >= 3 << 8 && front->detail >= 3 << 8) || rear->waiting || front->waiting)
                continue;
            beside = CAR_WIDTH - absolute(place_across(rear, course) - place_across(front, course));
            if (beside <= 0 || beside < overlap)
                continue;
            closing = rear->speed - front->speed;
            overlap >>= 1;
            if (closing > 0)
                overlap += multiply(closing, SLIDE);
            push_along(rear, -overlap);
            push_along(front, overlap);
            if (closing <= 0)
                break;
            what = arcade_contact(rear, front);
            closing = multiply(closing, front->spin ? FIXED(0.55) : FIXED(0.8));
            rear->speed -= closing;
            front->speed += closing;
            if (what && !(rear->spin | rear->flip | front->spin | front->flip)) {
                if (what & SPIN) {
                    arcade_start_spin(rear, what & 1);
                    arcade_start_spin(front, ~what & 1);
                } else {
                    arcade_start_flip(rear);
                    arcade_start_flip(front);
                }
            }
            break;
        }
    }
}

/* A hit car as it is drawn. A contact gives a computer's car the other's heading at once, up to 90 degrees off when
 * the player slides into it, and its next step gives it its own back: it was seen to snap round and back, over and over
 * while the two touched. In the arcade a hit turns it toward the other's heading by 0x40 a tick, 8 degrees in 24 ticks, and it
 * straightens up as it goes back to its lane (0x15954). So it is drawn that way: lean_cars, after the contacts, puts that
 * in its yaw, and unlean takes it out before anything else reads it. The contacts and its driving are as they were.
 * So in every race with computer's cars, whatever the difficulty, and on linked consoles too: each works out every car by
 * itself there, and what the cars drive by is to the byte what it is without this. Not in the attract, whose cars are placed. */
#define LEAN_STEP 123
#define LEAN_MOST 1472
#define TURN_MOST 819           /* 4.5 degrees a tick: a path turns less. More is the car aiming at it anew after a shove */
static void lean_to(Car *car, s32 heading)      /* a contact with a car of that heading, before it changes the car's yaw */
{
    s32 lean;

    if (IS_ATTRACT)
        return;
    if (!car->hit) {
        if (!car->lean && !car->lean_ticks)
            car->way = car->yaw;
        car->hit = 1;
        car->kept = car->yaw;
    }
    lean = (s16)(heading - car->kept);
    car->lean_to = clamp(lean, -LEAN_MOST, LEAN_MOST);
    car->lean_ticks = TICKS(24);
}

/* The first of ai_cars_step and ai_cars_step_two_player: every car as it drives again */
void unlean_cars(void) asm("arcade_unlean_cars");
void unlean_cars(void)
{
    Car *car = AI_CARS_FIRST;
    s32 k = AI_CAR_COUNT;

    if (!k)
        return;
    for (; k; k--, car = car->next) {
        unlean(car);
        car->tilt_yaw = car->yaw;
        if (car->lean_ticks)
            car->lean_ticks--;
    }
    ARCADE_AI.stepped = 1;
}

/* The last of one_player_cars_step */
void lean_cars(void) asm("arcade_lean_cars");
void lean_cars(void)
{
    Car *car = AI_CARS_FIRST;
    s32 k = AI_CAR_COUNT;

    if (!k)
        return;
    for (; k; k--, car = car->next) {
        s32 lean = car->lean, way, turn, pitch, roll, sin, cos;

        if (!lean && !car->lean_ticks)
            continue;
        if (ARCADE_AI.stepped) {
            way = car->hit ? car->kept : car->yaw;
            turn = (s16)(way - car->way);
            car->way = way;
            if (car->spin || car->flip || car->lean_ticks <= 4)
                car->lean_to = 0;
            else
                lean -= turn - clamp(turn, -TURN_MOST, TURN_MOST);
            turn = car->lean_to - lean;
            lean += clamp(turn, -LEAN_STEP, LEAN_STEP);
            car->lean = lean = clamp(lean, -LEAN_MOST, LEAN_MOST);
        }
        car->kept = car->yaw;
        car->yaw = car->way + lean;
        car->hit = LEANS;
        /* a step near the player measures the ground before it turns the car: on banking, as it stood after a contact */
        car->kept_pitch = pitch = car->pitch;
        car->kept_roll = roll = car->roll;
        if ((car->detail >> 8) >= 4 && !car->spin && !car->flip) {
            turn = (s16)(car->yaw - car->tilt_yaw);
            sin = sine(turn);
            cos = cosine(turn);
            car->pitch = multiply(pitch, cos) + multiply(roll, sin);
            car->roll = multiply(roll, cos) - multiply(pitch, sin);
        }
    }
    ARCADE_AI.stepped = 0;
}

/* A tick, before CCE's code moves the cars. r0-r7 are its to use. */
void arcade_ai(void) asm("arcade_ai");
void arcade_ai(void)
{
    Near near[NEAR_MOST], *n, *player = near, *end = near;
    s32 count = AI_CAR_COUNT, points = AI_CARS_FIRST->points, course = COURSE;
    s32 k, ahead = 0, in_view = 0, sin, cos, step, point, lap, was_ahead, gap = spacing[course], low, high, view_sin, view_cos;
    u32 own;
    u8 *order = AI_CARS_ORDER + AI_CARS_DONE;

    follow_player(points);
    if (course < 3)
        touch_far(count, points, course);
    sin = sine(ARCADE_AI.yaw);
    cos = cosine(ARCADE_AI.yaw);
    view_sin = sine((s16)PLAYER[HEADING]);      /* the view is the player's car's, turned into the corner or not */
    view_cos = cosine((s16)PLAYER[HEADING]);
    if (ARCADE_AI.spin_wait)
        ARCADE_AI.spin_wait--;
    if (PLAYER_SPIN_OUT || PLAYER_FLIP)
        ARCADE_AI.crash_wait = TICKS(224);
    else if (ARCADE_AI.crash_wait)
        ARCADE_AI.crash_wait--;
    for (step = 0, k = ARCADE_AI.in_view; step < 5 && k >= view_step[course]; step++)
        k -= view_step[course];

    low = limits[step][0];
    high = limits[step][1];
    point = ARCADE_AI.point;
    lap = ARCADE_AI.lap;
    was_ahead = ARCADE_AI.ahead;

    end->car = PLAYER_CAR;
    end->ahead = 0;
    end++;

    for (k = 0; k < count; k++) {
        s32 number = order[k];
        Car *car = AI_CARS_FIRST + number;
        s32 way = car->point - point, place, add, x, z;

        /* its speed, by how far ahead of or behind the player it is: the arcade's 0x1140C */
        add = (((lap - car->lap) * points - way) * gap) >> 4;
        if (add < 0)
            ahead++;
        place = k - was_ahead + (k >= was_ahead) + 1;
        if (!car->spin && !car->flip && !car->waiting) {
            s32 class = class_of(car), front = (way * gap) >> 4;
            if (car->shoved && car->in_wall && kmh(car) > (class ? 310 : 240))
                arcade_start_flip(car);     /* knocked into a wall: the arcade's 0x15BE0 */
            else if (car->on_grass && kmh(car) > 100 * (class + 1)) {
                /* off the road: the same routine. It ends up slower than the player. */
                car->speed = PLAYER_KMH > 50 ? (PLAYER_KMH - 50) << 16 : 0;
                arcade_start_spin(car, car->across > 0);
            } else if (class == 0 && step <= 2 && !ARCADE_AI.spin_wait && car->lap > (course ? 2 : 4) && front >= 1 && front <= 11) {
                /* a slow car in front spins, a lap behind or not: the arcade's 0x15D64 */
                ARCADE_AI.spin_wait = TICKS(320);
                arcade_start_spin(car, 0);
            }
        }
        add = clamp(add, low, high);
        if ((u32)place < 8)
            add = clamp(add + by_place[place], -63, 63);
        /* the speed on its path is the arcade's, or for the two courses it hasn't got, the bot's: 2 km/h x 1/256 x 64 */
        own = course < 3 ? line_speed(car, course, own_share[number]) : path_speeds[path_start[course - 3] + car->point] * own_share[number] >> 16;
        if (course < 3 || car->spin || car->flip || car->slowed)
            arcade_speed(car, &aims[number], own, add);
        else {
            add = (add << 8) - car->catch_up;
            car->catch_up += clamp(add, -77, 77);
            add = own + (car->catch_up >> 2);
            car->wanted = add < 40 * 64 ? 40 * 64 : add;
        }
        if (car->shoved) {
            car->shoved--;
            arcade_shove(car, car->shove_x << 4, car->shove_z << 4);
            car->shove_x = car->shove_x * 9 >> 4;       /* the arcade's 0.75 a tick */
            car->shove_z = car->shove_z * 9 >> 4;
        }
        car->on_grass = 0;
        if ((car->detail >> 8) > 1 && !car->waiting && !car->spin && !car->flip && car->shoved <= 4)
            keep_lane(car, course);

        x = car->x - PLAYER_X;
        z = car->z - PLAYER_Z;
        if (absolute(x) < VIEW && absolute(z) < VIEW) {
            s32 front = multiply(z, view_cos) - multiply(x, view_sin), side = multiply(x, view_cos) + multiply(z, view_sin);
            if (front >= 0 && front < VIEW && absolute(side) < front + FIXED(5))
                in_view++;
        }

        /* is it near? */
        if (absolute(x) > NEAR || absolute(z) > NEAR || end == near + NEAR_MOST)
            continue;
        if (way > points / 2)
            way -= points;
        if (way < -points / 2)
            way += points;
        if (absolute(way) > 10)
            continue;           /* on another part of the course */
        way = multiply(z, cos) - multiply(x, sin);
        for (n = end++; n > near && n[-1].ahead < way; n--)
            *n = n[-1];
        n->car = car;
        n->ahead = way;
    }
    ARCADE_AI.ahead = ahead;
    ARCADE_AI.in_view = in_view;

    while (player->car != PLAYER_CAR)
        player++;
    for (n = near; n < end; n++) {
        s32 from = player - n, to;
        Car *car = n->car;
        if (!from || absolute(from) > 8 || kmh(car) <= 100 || car->waiting || car->spin || car->flip || car->shoved > 4
            || apart(car, PLAYER_CAR) > FIXED(32))
            continue;
        to = pick_lane(car, n == near ? 0 : n[-1].car, from);
        if (to != NOWHERE)
            change_lane(car, to);
    }
}

/* Two computer's cars touch: 0, or what it does to the first of them, as ai_take_contact takes it. The
 * second goes the other way. The arcade's 0x15508. */
#define FLIP 0x80000000
s32 arcade_contact(Car *a, Car *b)
{
    s32 closing = absolute(a->speed - b->speed) >> 16, first_lap = ARCADE_AI.lap <= 0;

    if (!ARCADE_AI.found)       /* not a race for arcade_ai: CCE's contacts */
        return 0;
    if (closing > 158)
        return FLIP;
    if (closing > (first_lap ? 100 : 85) || (!first_lap && closing >= 80 && (a->spin | b->spin)))
        return SPIN | (a->across > b->across);
    return 0;
}

/* What a contact does to a computer's car, on its way to ai_take_contact: the car, its heading, the move, the
 * heading and the speed it gets, then SPIN and FLIP. The car slides on after the move, as the arcade's does (0x15954):
 * there 24 ticks, each 0.75 of the one before. */
typedef struct {
    Car *car;
    s32 yaw, x, z, new_yaw, speed;
    u32 what;
} Contact;

#define SHOVE_MOST 6144         /* 1.5 m */
void arcade_shoved(const Contact *) asm("arcade_shoved");
void arcade_shoved(const Contact *c)
{
    lean_to(c->car, c->new_yaw);
    if (!ARCADE_AI.found)
        return;
    c->car->shoved = TICKS(24);
    c->car->shove_x = clamp((c->x >> 4) * 21 >> 4, -SHOVE_MOST, SHOVE_MOST);
    c->car->shove_z = clamp((c->z >> 4) * 21 >> 4, -SHOVE_MOST, SHOVE_MOST);
}

#define FRONT FIXED(3)          /* a car's length less its width, by car_radius: farther ahead than aside by this is the front */

/* What a contact does to the player's car and the other: the arcade's 0x15200. End to end the two trade 0.8 of the
 * difference in speed at once, 0.55 if the player spins, and slide apart, 0.75 a tick of the move before, by 4 times
 * what they moved against each other in the tick they touched. Side to side each gets 1 km/h a tick closer to the other's
 * speed, and only when they meet at 30 km/h or more.
 * What sends the player's car flying is not a hit's strength but what CCE makes of it, and that is left out: no contact turns
 * the car, as in the arcade (0x158CC only moves it), and only one counts in a tick (0x5014EC), here the hardest. A
 * difference of more than 160 km/h, where the arcade flips a car, counts as 160. That limit is ours. */
#define HIT_MOST FIXED(160)
#define SIDE_CHANGE FIXED(57.5 / 30)
#define SLIDE_FIRST FIXED(0.8 / 108)    /* metres for a km/h: then 0.576 a tick, the arcade's 0.75 in ours */
static void arcade_hit(Contact *c, s32 closing, s32 end)
{
    s32 *p = PLAYER, speed = ARCADE_AI.speed * 108, change = 0, x = 0, z = 0;
    Car *car = c->car;

    p[SPEED] = ARCADE_AI.speed;
    p[HEADING] = ARCADE_AI.heading;
    if (end) {
        change = multiply(clamp(car->speed - speed, -HIT_MOST, HIT_MOST), PLAYER_SPIN_OUT ? FIXED(0.55) : FIXED(0.8));
        x = multiply(speed, sine(PLAYER_TRAVEL)) - multiply(car->speed, sine(car->yaw));
        z = multiply(car->speed, cosine(car->yaw)) - multiply(speed, cosine(PLAYER_TRAVEL));
        while (distance(x, z) > HIT_MOST)
            x -= x >> 3, z -= z >> 3;
        x = multiply(x, SLIDE_FIRST);
        z = multiply(z, SLIDE_FIRST);
        car->shove_x = -x >> 4;
        car->shove_z = -z >> 4;
    } else if (absolute(closing) >= FIXED(30))
        change = car->speed < speed ? -SIDE_CHANGE : SIDE_CHANGE;
    c->speed = car->speed - change;
    if (absolute(change) > ARCADE_AI.hardest) {
        ARCADE_AI.hardest = absolute(change);
        ARCADE_AI.change = multiply(change, FIXED(1 / 108.0));
        ARCADE_AI.slide_x = x;
        ARCADE_AI.slide_z = z;
        ARCADE_AI.slide_ticks = TICKS(24);
    }
}

/* one_player_cars_step's call of ai_car_contacts: every contact of the player's car in a tick */
#define PUSH_MOST FIXED(0.5)    /* metres a tick the cars it overlaps push it out by, all together: half of the overlap of two */
extern void ai_car_contacts(void *) asm("ai_car_contacts");
void arcade_player_contacts(void) asm("arcade_player_contacts");
void arcade_player_contacts(void)
{
    s32 *p = PLAYER, x, z, push_x, push_z;

    if (AI_CAR_COUNT && !ARCADE_AI.stepped) {           /* paused */
        Car *car = AI_CARS_FIRST;
        s32 k;

        for (k = AI_CAR_COUNT; k; k--, car = car->next)
            unlean(car);
    } else if (ARCADE_AI.found && ARCADE_AI.slide_ticks) {
        ARCADE_AI.slide_ticks--;
        p[0] += ARCADE_AI.slide_x;
        p[2] += ARCADE_AI.slide_z;
        ARCADE_AI.slide_x = multiply(ARCADE_AI.slide_x, FIXED(0.576));
        ARCADE_AI.slide_z = multiply(ARCADE_AI.slide_z, FIXED(0.576));
    }
    x = p[0];
    z = p[2];
    ARCADE_AI.heading = p[HEADING];
    ARCADE_AI.speed = p[SPEED];
    ARCADE_AI.change = 0;
    if (ARCADE_AI.found)
        ARCADE_AI.hardest = -1;
    ai_car_contacts(p);
    if (!ARCADE_AI.found)
        return;
    p[SPEED] += ARCADE_AI.change;
    push_x = p[0] - x;
    push_z = p[2] - z;
    while (distance(push_x, push_z) > PUSH_MOST)
        push_x -= push_x >> 3, push_z -= push_z >> 3;
    p[0] = x + push_x;
    p[2] = z + push_z;
}

/* The same for one with the player's car, and whether the two spin or flip: the arcade's 0x15508. There only the
 * player's own front starts a crash (0x1560C), not a car that hits it from behind or the side, nor one that is
 * spinning already, nor any for 224 ticks after the last crash (0x501124). CCE spins the player alone at 150 km/h
 * and flips at 300. */
void arcade_player_contact(Contact *) asm("arcade_player_contact");
void arcade_player_contact(Contact *c)
{
    Car *car = c->car;
    s32 turn, closing, sin, cos, x, z, front, side;

    arcade_shoved(c);
    if (!ARCADE_AI.found)
        return;
    lean_to(car, ARCADE_AI.heading);
    c->what = 0;

    /* how fast the player runs up to it, and where it was a tick ago, before they touched */
    turn = PLAYER_TRAVEL - car->yaw;
    closing = (PLAYER_KMH << 16) - multiply(car->speed, cosine(turn));
    sin = sine(PLAYER_TRAVEL);
    cos = cosine(PLAYER_TRAVEL);
    x = car->x - PLAYER_X;
    z = car->z - PLAYER_Z;
    front = multiply(z, cos) - multiply(x, sin) + multiply(closing, FIXED(1 / 108.0));
    side = multiply(x, cos) + multiply(z, sin);
    arcade_hit(c, closing, absolute(front) - absolute(side) >= FRONT);
    closing = absolute(closing) >> 16;
    PLAYER_EVENTS &= ~(PLAYER_SPINS | PLAYER_FLIPS);
    if (closing < 120 || front - absolute(side) < FRONT || ARCADE_AI.crash_wait || PLAYER_SPIN_OUT || PLAYER_FLIP || car->spin || car->flip)
        return;
    if (closing >= (ARCADE_AI.lap <= 0 ? 160 : 155)) {
        c->what = FLIP;
        PLAYER_EVENTS |= PLAYER_FLIPS;
        PLAYER_IMPACT_SIDES = 0x3C0;
    } else {
        s32 left = car->across > ARCADE_AI.across;
        c->what = SPIN | left;
        PLAYER_EVENTS |= left ? 0x28000000 : 0x18000000;
    }
}
