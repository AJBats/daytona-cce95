/* Ultimate, arcade_ai: ours, not in CCE.
 * The computer's cars take notice of the player and of each other, as in Sega's arcade game (Model 2,
 * 1994). docs/arcade_ai.md has the arcade's own code, with addresses, and what was left out.
 *
 * CCE's cars follow a path, each in its lane, and never look at the player. Once a tick, before
 * CCE's code moves them, this:
 * - follows the player's car along the computer cars' path, for its lane and its place in the race;
 * - gives each car a speed to add, by how far it is ahead of or behind the player (arcade_ai);
 * - picks a lane for the cars within 32 m of the player (pick_lane);
 * - lets one of the slow cars ahead of the player spin now and then (arcade_ai).
 * CCE's own code still changes the lanes, moves the cars and works out their contacts; arcade_contact
 * says when one of those is hard enough for a spin or a flip.
 *
 * One player's races only. In a linked race each console works out every car by itself, and the arcade
 * leaves its cars' lanes alone too when consoles are linked (0x129F4), so there CCE's cars are as
 * they were. Everything here comes from the race's own state, so a replay should go as the race did.
 *
 * tools/build_race.py compiles this into build/race/arcade_ai.s, which race.s includes. */

typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;

#define FIXED(x) ((s32)((x) * 65536.0))

/* A computer's car, 256 bytes. The last three fields are ours: CCE uses nothing past +0xC3. */
typedef struct {
    s32 x, y, z;                /* +0x00, metres, 16.16 */
    u8 pad0c[0x48 - 0x0C];
    s32 speed;                  /* +0x48, km/h, 16.16 */
    s32 across;                 /* +0x4C, metres from the path's middle, 16.16 */
    u8 pad50[0x60 - 0x50];
    s32 along;                  /* +0x60, how far from its point to the next, 0 to 1 */
    u8 pad64[0x80 - 0x64];
    s16 point;                  /* +0x80 */
    s16 points;                 /* +0x82 */
    u8 pad84[0x94 - 0x84];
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
    u8 padc3[0xE0 - 0xC3];
    s16 catch_up;               /* +0xE0, km/h to add to the speed it wants, 8.8 */
    u8 avoiding;                /* +0xE2, the car it is going round: its number + 1, 255 the player, 0 none */
    u8 grid_class;              /* +0xE3, from the grid: 0 the slow ones, the others up to 4 */
    u8 arcade_ai[16];           /* +0xE4, the first car's: ARCADE_AI */
    u8 padf4[0x100 - 0xF4];
} Car;

/* A point of the path, 24 bytes */
typedef struct {
    s32 x, y, z;
    s16 pitch, roll;
    u16 flags, width;           /* width: metres to each side, 8.8 */
    s16 yaw, pad;
} Point;

/* The player's car */
#define PLAYER ((s32 *)CARS)
#define PLAYER_X PLAYER[0]
#define PLAYER_Z PLAYER[2]
#define PLAYER_CAR ((Car *)CARS)
#define PLAYER_KMH PLAYER[0x34 / 4]

extern u8 CARS[] asm("CARS");
extern Car *AI_CARS_FIRST asm("AI_CARS_FIRST");
extern s8 AI_CAR_COUNT asm("AI_CAR_COUNT"), AI_CARS_DONE asm("AI_CARS_DONE");
extern u8 AI_CARS_ORDER[] asm("AI_CARS_ORDER");
extern const Point *AI_PATH_1 asm("AI_PATH_1");
extern s8 AI_LEVEL asm("AI_LEVEL"), COURSE asm("COURSE");
extern s32 sine(s32) asm("sine"), cosine(s32) asm("cosine");
extern void arcade_change_lane(Car *, s32 to) asm("arcade_change_lane");
extern void arcade_start_spin(Car *, s32 side) asm("arcade_start_spin");

/* Where the player is on the computer cars' path. It stands in the first car's record, past what a car uses there;
 * ai_cars_place clears it with the cars at a race's start. */
extern struct {
    s16 point, lap;
    s32 across;                 /* as a car's */
    s32 yaw;                    /* the path's there */
    s16 spin_wait;              /* ticks before another car may spin ahead of the player */
    s8 found;                   /* 1 once the player's point has been looked for */
    s8 ahead;                   /* how many cars were ahead of the player last tick */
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
/* Segments to the player that count for the catch-up, behind the player and ahead: the arcade's
 * difficulties 1, 2 and 3 (0x230DE8) for our three */
static const s8 limits[3][2] = {{-32, 32}, {-16, 8}, {-8, 2}};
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

    if (me->grid_class == 0) {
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

/* Gives a car a lane, as the arcade counts them, unless it is there or on the way. The lane is kept inside the
 * narrowest place of the next LOOK points, so that no car is still out wide where the road narrows. */
#define LOOK 6
static void change_lane(Car *car, s32 to)
{
    s32 width = 0x7FFFFFFF, k, i = car->point, going;

    for (k = 0; k < LOOK; k++) {
        s32 here = AI_PATH_1[i].width << 8;
        if (here < width)
            width = here;
        if (++i >= car->points)
            i = 0;
    }
    to = clamp(-to, -width, width);
    going = car->across;
    if (car->change_ticks)
        going += car->change_step * car->change_ticks;
    if (absolute(to - going) > LANE / 2)
        arcade_change_lane(car, to);
}

/* A tick, before CCE's code moves the cars. r0-r7 are its to use. */
void arcade_ai(void) asm("arcade_ai");
void arcade_ai(void)
{
    Near near[NEAR_MOST], *n, *player = near, *end = near;
    s32 count = AI_CAR_COUNT, points = AI_CARS_FIRST->points, level = AI_LEVEL, course = COURSE;
    s32 k, ahead = 0, sin, cos;
    u8 *order = AI_CARS_ORDER + AI_CARS_DONE;

    follow_player(points);
    sin = sine(ARCADE_AI.yaw);
    cos = cosine(ARCADE_AI.yaw);
    if (ARCADE_AI.spin_wait)
        ARCADE_AI.spin_wait--;

    end->car = PLAYER_CAR;
    end->ahead = 0;
    end++;

    for (k = 0; k < count; k++) {
        Car *car = AI_CARS_FIRST + order[k];
        s32 way = car->point - ARCADE_AI.point, place, add, x, z;

        /* its speed, by how far ahead of or behind the player it is: the arcade's 0x1140C */
        add = (((ARCADE_AI.lap - car->lap) * points - way) * spacing[course]) >> 4;
        if (add < 0)
            ahead++;
        place = k - ARCADE_AI.ahead + (k >= ARCADE_AI.ahead) + 1;
        if (car->grid_class == 0 && !ARCADE_AI.spin_wait && level < 2 && car->lap > (course ? 1 : 3)
            && add <= -1 && add >= -11 && !car->spin && !car->flip && !car->waiting) {
            /* a slow car ahead spins: the arcade's 0x15D64 */
            ARCADE_AI.spin_wait = TICKS(320);
            arcade_start_spin(car, 0);
        }
        add = clamp(add, limits[level][0], limits[level][1]);
        if ((u32)place < 8)
            add += by_place[place];
        add = (add << 8) - car->catch_up;
        car->catch_up += clamp(add, -77, 77);

        /* is it near? */
        x = car->x - PLAYER_X;
        z = car->z - PLAYER_Z;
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

    while (player->car != PLAYER_CAR)
        player++;
    for (n = near; n < end; n++) {
        s32 from = player - n, to;
        Car *car = n->car;
        if (!from || absolute(from) > 8 || kmh(car) <= 100 || car->waiting || car->spin || car->flip
            || apart(car, PLAYER_CAR) > FIXED(32))
            continue;
        to = pick_lane(car, n == near ? 0 : n[-1].car, from);
        change_lane(car, to != NOWHERE ? to : lane(car));
    }
}

/* Two computer's cars touch: 0, or what it does to the first of them, as ai_take_contact takes it. The
 * second goes the other way. The arcade's 0x15508. */
#define FLIP 0x80000000
#define SPIN 0x8000
s32 arcade_contact(Car *a, Car *b) asm("arcade_contact");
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
