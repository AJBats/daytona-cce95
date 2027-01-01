/* Ultimate, coach: ours, but for CCE's own coach at the end.
 * SHARED_COACH, a setting, says which coach the race has. DUSA's is all but the last part of this file.
 * He speaks when DUSA's did, with DUSA's recordings (tools/coach_convert.py), and of walls and touches from
 * behind when the arcade's did. docs/coach.md has each line, what brings it, and the addresses in both games.
 *
 * coach_start  the race's first tick; "And they're underway" follows a second later
 * coach_step   each tick of a race and for each player, after coach_start: what he says about the driving
 * coach_touch  after a tick's contacts between cars, which come behind coach_step: it keeps them for the next
 * coach_lap    the lap calls where no checkpoint gives time: two players and time attack
 * coach_time   at each checkpoint that gives time: the announcer, and what the coach adds a second later
 * coach_goal   the race is over: the arcade's "A new winner!"
 * coach_says   any line, and how long he then keeps quiet about the driving. While he still speaks it waits
 *
 * National Park and Desert City aren't in DUSA: their places and checkpoints are ours. With two players on a console he
 * follows both cars and speaks of what comes first; with two consoles each has the coach of its own player.
 *
 * tools/build_race.py compiles this into build/race/coach.s, which race.s includes. */

typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;

/* DUSA counts 20 ticks a second, the race here 30 */
#define TICKS(dusa) ((dusa) * 3 / 2)
#define METRES(m) ((s32)(m) << 16)
/* A distance under 128 metres in 16 bits */
#define MIDDLE(x) ((s16)((unsigned)(x) >> 8))

/* The songs of sequence bank 1. The numbers are CCE's where it has the line */
enum {
    OFF_THE_TRACK = 0, SEVEN_LAPS = 1, FIVE_LAPS = 2, GUARD_THE_BUMPER = 3, ARE_YOU_ALL_RIGHT = 4, WRONG_WAY = 5,
    EASY_ON_THE_CAR = 6, NICE_RECOVERY = 7, GREAT_DRIVING = 8, MELT_THE_TYRES = 9, LOOK_OUT_BEHIND = 11,
    LOOKING_GOOD = 12, TAKE_HIM = 13, TIME_EXTENDED = 14, TERRIFIC = 15, UNDER_WAY = 16, FINAL_LAP = 17,
    TIME_EXTENSION = 22, TIME_EXTENSION_2 = 23
};
/* The arcade's lines, by their number in ARCn.BIN (tools/arcade_voices.py) */
enum {
    CRASH_AT_TURN_THREE = 0, TWO_LAPS_TO_GO = 1, FINISH_LINE = 2, FINAL_STRETCH = 3, MAKE_A_HOLE = 4, RED_LINE_ON_THE_TACH = 5,
    FALLING_BEHIND = 6, RUNNING_LAST = 7, GOOD_RACE = 8, SPEED_IN_THE_TURNS = 9, STAY_LOW = 10, PICK_IT_UP = 11, SLIPPING = 12,
    PLENTY_OF_GAS = 13, ALL_OVER_THE_TRACK = 14, NEW_WINNER = 15, ROLLING_START = 16, TOUGH_COURSE = 17, RUNNING = 18
};
/* Among the songs: with this, one of the arcade's lines */
enum { ARCADE = 0x40 };

/* The player's car (src/race/names.s) */
typedef struct {
    s32 x, y, z;
    u8 pad0c[0x0E - 0x0C];
    s16 heading;                /* +0x0E, 65536 to the turn */
    u8 pad10[0x24 - 0x10];
    s32 speed;                  /* +0x24, metres a tick, 16.16 */
    u8 pad28[0x30 - 0x28];
    s32 events;                 /* +0x30, what the tick did: see TOUCH_CAR */
    s32 kmh;                    /* +0x34 */
    u8 pad38[0x68 - 0x38];
    s32 rear_slip;              /* +0x68 */
    u8 pad6c[0xB0 - 0x6C];
    s32 spin_out, flip;         /* +0xB0, ticks left */
    u8 padb8[0xD4 - 0xB8];
    s32 rpm;                    /* +0xD4, as shown */
    u8 padd8[0x108 - 0xD8];
    s32 move_x, move_z;         /* +0x108, what the tick moved it by */
    u8 pad110[0x170 - 0x110];
    s16 impact_ticks;           /* +0x170, after hitting a wall */
    u8 pad172[0x176 - 0x172];
    s16 wheelspin_ticks;        /* +0x176 */
    u8 pad178[0x190 - 0x178];
    s16 scrape_ticks;           /* +0x190 */
    u8 pad192[0x1A4 - 0x192];
    u16 sector;                 /* +0x1A4 */
    u8 pad1a6[0x1CA - 0x1A6];
    s8 place;                   /* +0x1CA, from 1 */
    u8 pad1cb[0x1D8 - 0x1CB];
} Car;

/* A computer's car */
typedef struct {
    s32 x, y, z;
    u8 pad0c[0x0E - 0x0C];
    s16 heading;                /* +0x0E */
    u8 pad10[0x48 - 0x10];
    s16 kmh;                    /* +0x48, and its fraction */
    u8 pad4a[0x95 - 0x4A];
    s8 lap;                     /* +0x95, from 1 */
    u8 pad96[0x100 - 0x96];
} AiCar;

typedef struct {
    u8 pad00[1];
    u8 section;                 /* 0 at the finish line */
    u8 pad02[6];
    u16 lap;                    /* the laps done; at the line coach_time comes before it counts */
    u8 pad0a[0x84 - 0x0A];
} Record;

/* What he remembers of a player */
typedef struct {
    u8 wrong_way;               /* ticks the wrong way since he said so */
    u8 sector;                  /* the last tick's, its low byte */
    u8 was;                     /* the last tick's trouble */
    u8 mishap;                  /* the line about one that is over, until he may speak */
    u8 touched;                 /* 1: a car touched the rear in the last tick */
    u8 pad05;
} Follow;

/* 32 bytes of ram.s */
extern struct {
    Follow of[2];
    s16 quiet;                  /* ticks before he speaks of the driving again */
    u8 adds;                    /* ticks to what he adds to "Go!" or "Time extension" */
    s8 count;                   /* the checkpoints so far: of the last laps, or on our two courses of this lap */
    u8 add;                     /* the song he adds, or 0 */
    u8 last_lap;                /* the last lap call's song in coach_lap; in coach_time 1 once the last lap was called */
    u8 hold;                    /* ticks before he speaks of what just happened again */
    u8 next;                    /* the line that waits for the one he says, plus 1 */
    u8 extended;                /* 1 once a checkpoint gave time */
} COACH asm("COACH");
enum { FLIP = 1, SPIN = 2, WALL = 4 };
/* Car.events: the corners that touched something in the tick, and whether that was a car or a wall */
enum { TOUCH_SIDES = 0x3C0, TOUCH_CAR = 0x08000000 };
/* Half the arcade's outline of a car, 1.7 by 4.88 metres, in 256ths of a metre */
enum { HALF_WIDTH = 218, HALF_LENGTH = 625 };

/* The arcade counts 57.5 ticks a second */
#define ARCADE_TICKS(n) ((n) * 60 / 115)

extern s8 TWO_PLAYER asm("TWO_PLAYER"), COURSE asm("COURSE");
extern s8 SHARED_MODE asm("SHARED_MODE");               /* 3, 4 two consoles linked */
extern s8 SHARED_LINK_PLAYER asm("SHARED_LINK_PLAYER"); /* which of the two this one is */
extern s8 WRONG_WAY_SIGN[2][3] asm("WRONG_WAY_SIGN");
extern s8 STEERING_ALLOWED[2] asm("STEERING_ALLOWED"), RIVALS_ON asm("RIVALS_ON");
extern s8 AI_CAR_COUNT asm("AI_CAR_COUNT");
extern Car CARS[2] asm("CARS");
extern AiCar *AI_CARS_FIRST asm("AI_CARS_FIRST");
extern Record PLAYER_RECORDS[2] asm("PLAYER_RECORDS");
extern u16 RACE_CLOCK asm("RACE_CLOCK");
extern u8 CLOCK_TICKS asm("CLOCK_TICKS");
extern u16 RACE_LAPS asm("RACE_LAPS");               /* the race's laps less 1 */
extern s32 sine(s32) asm("sine"), cosine(s32) asm("cosine");       /* 16.16 */
extern s32 main_coach_speaking(void) asm("main_coach_speaking");
extern s8 SHARED_COACH asm("SHARED_COACH");             /* 0 DUSA's, 1 CCE's */
extern u8 AI_PLACE_WAS asm("AI_PLACE_WAS");
extern void play_voice(s32 voice) asm("play_voice");
extern void main_play_sound(s32 control, s32 bank, s32 song) asm("main_play_sound");
extern s32 arcade_has(s32 line) asm("arcade_has");
extern void arcade_line(s32 line) asm("arcade_line");
extern void stop_sounds(void) asm("stop_sounds");
void coach_start(void) asm("coach_start");
void coach_step(s32 player) asm("coach_step");
void coach_touch(void) asm("coach_touch");
void coach_lap(s32 song, const Record *) asm("coach_lap");
void coach_near(const u8 *, const Car *, s32) asm("coach_near");
void coach_time(Record *) asm("coach_time");
void coach_says(s32 song, s32 quiet) asm("coach_says");
void coach_goal(void) asm("coach_goal");

/* The places, in this game's sectors, and what may be said there: DUSA's on its three courses, ours on the other two */
typedef struct {
    u8 course, sector, song;
} Place;
static const Place PLACES[] = {
    {0, 37, MELT_THE_TYRES}, {0, 77, LOOKING_GOOD}, {0, 102, MELT_THE_TYRES},
    {1, 45, MELT_THE_TYRES}, {1, 58, LOOKING_GOOD}, {1, 70, MELT_THE_TYRES}, {1, 84, MELT_THE_TYRES},
    {1, 95, MELT_THE_TYRES}, {1, 115, MELT_THE_TYRES}, {1, 117, OFF_THE_TRACK}, {1, 118, OFF_THE_TRACK},
    {2, 63, GREAT_DRIVING}, {2, 82, MELT_THE_TYRES}, {2, 110, GREAT_DRIVING}, {2, 207, LOOKING_GOOD},
    {2, 239, MELT_THE_TYRES},
    {3, 56, LOOKING_GOOD}, {3, 62, MELT_THE_TYRES}, {3, 91, MELT_THE_TYRES},
    {4, 25, MELT_THE_TYRES}, {4, 31, MELT_THE_TYRES}, {4, 86, MELT_THE_TYRES}, {4, 93, MELT_THE_TYRES},
    {4, 105, LOOKING_GOOD},
};

/* Where he looks for a car to pass, once as the player comes there. On Three Seven the arcade's places by the laps left, the
 * last for any more; on the others one sector: the arcade's at Seaside, ours on National Park and Desert City, none on
 * Dinosaur Canyon */
static const u8 TAKE_HIM_BY_LAPS_LEFT[16] = {0, 0, 73, 67, 28, 73, 73, 0, 28, 73, 0, 73, 67, 28, 73, 73};
static const u8 TAKE_HIM_AT[6] = {0, 0, 185, 72, 51};

/* What he adds at each checkpoint of the last 8, 4 and 2 laps of DUSA's courses, by course and count from 1; 0 nothing.
 * The constants are an even number of bytes, as tools/driving_test.py reads them */
static const u8 LAST_LAPS[4] = {8, 4, 2};
static const u8 ADDS[3][8] = {
    {SEVEN_LAPS, TIME_EXTENDED, FIVE_LAPS, TIME_EXTENDED, GREAT_DRIVING, TIME_EXTENDED},
    {TIME_EXTENDED, 0, TIME_EXTENDED, 0, 0, TERRIFIC},
    {0, 0, 0, 0, 0, 0, 0, LOOKING_GOOD},
};

/* The arcade's own lines by place (0x2332AC), on a disc that has them (arcade_lines.c): its segment as our sector, when he says
 * it there, and the laps left after this one, a bit each (15 for more). It asks once as the player comes there, and a line it
 * asks for while he speaks is lost. Its lines there that DUSA's coach has too come when they do in DUSA. One player's races
 * only */
enum { ALWAYS, FAST, SLOW, SLIDING, TWO_AHEAD, RED_LINE, LAST, PLACE };
typedef struct {
    u8 course, sector, line, when;
    u16 laps_left;
} ArcadePlace;
static const ArcadePlace ARCADE_PLACES[] = {
    {0, 28, MAKE_A_HOLE, TWO_AHEAD, 0xDA6C}, {0, 47, RUNNING, PLACE, 0xD268}, {0, 48, FALLING_BEHIND, LAST, 0x1028},
    {0, 48, RUNNING_LAST, LAST, 0xC6C0}, {0, 73, MAKE_A_HOLE, TWO_AHEAD, 0x2110},
    {0, 79, CRASH_AT_TURN_THREE, ALWAYS, 0x1488}, {0, 86, RED_LINE_ON_THE_TACH, RED_LINE, 0xC260},
    {0, 93, FINISH_LINE, ALWAYS, 0x0001}, {0, 93, PLENTY_OF_GAS, ALWAYS, 0x0804}, {0, 100, MAKE_A_HOLE, TWO_AHEAD, 0x0020},
    {0, 100, SPEED_IN_THE_TURNS, FAST, 0x0480}, {0, 100, STAY_LOW, FAST, 0xC240}, {0, 100, PICK_IT_UP, SLOW, 0xC6C0},
    {0, 110, RED_LINE_ON_THE_TACH, RED_LINE, 0xFB5C},
    {1, 13, PICK_IT_UP, SLOW, 0x9549}, {1, 13, GOOD_RACE, FAST, 0x0001}, {1, 19, RUNNING, PLACE, 0x4822},
    {1, 21, STAY_LOW, FAST, 0x0001}, {1, 21, PICK_IT_UP, SLOW, 0x0001}, {1, 33, PLENTY_OF_GAS, ALWAYS, 0x0001},
    {1, 33, STAY_LOW, FAST, 0x9548}, {1, 33, PICK_IT_UP, SLOW, 0x9548}, {1, 44, STAY_LOW, FAST, 0x4822},
    {1, 44, PICK_IT_UP, SLOW, 0x4822}, {1, 52, PICK_IT_UP, SLOW, 0x2294}, {1, 52, GOOD_RACE, FAST, 0x2294},
    {1, 54, GOOD_RACE, FAST, 0x9548}, {1, 55, PICK_IT_UP, SLOW, 0x9548}, {1, 60, STAY_LOW, FAST, 0x2294},
    {1, 60, PICK_IT_UP, SLOW, 0x2294}, {1, 62, RUNNING, PLACE, 0x4822}, {1, 62, SLIPPING, SLIDING, 0x0001},
    {1, 80, SPEED_IN_THE_TURNS, FAST, 0x4822}, {1, 80, PICK_IT_UP, SLOW, 0x4822}, {1, 93, SPEED_IN_THE_TURNS, FAST, 0x9549},
    {1, 94, PICK_IT_UP, SLOW, 0x9549}, {1, 105, RUNNING, PLACE, 0x0001}, {1, 111, SLIPPING, SLIDING, 0xDD6A},
    {1, 115, SPEED_IN_THE_TURNS, FAST, 0x2294}, {1, 116, PICK_IT_UP, SLOW, 0x2294}, {1, 118, FINAL_STRETCH, ALWAYS, 0x0001},
    {1, 121, PICK_IT_UP, SLOW, 0x9548},
    {2, 13, PICK_IT_UP, SLOW, 0xFFFE}, {2, 53, GOOD_RACE, FAST, 0xFFFE}, {2, 53, PICK_IT_UP, SLOW, 0xFFFF},
    {2, 91, PICK_IT_UP, SLOW, 0xFFFF}, {2, 107, SPEED_IN_THE_TURNS, FAST, 0xFFFE}, {2, 107, STAY_LOW, FAST, 0x0001},
    {2, 201, SPEED_IN_THE_TURNS, FAST, 0xFFFE}, {2, 201, STAY_LOW, FAST, 0x0001},
    {2, 238, SPEED_IN_THE_TURNS, FAST, 0x0001}, {2, 238, STAY_LOW, FAST, 0xFFFE}, {2, 240, FINAL_STRETCH, ALWAYS, 0x0001},
};

/* CCE's coach: his lines as CCE has them, by its own songs where they differ from DUSA's */
enum { CCE_TWO_LAPS = 3, CHECK_POSITION = 10 };

static void begin(s32 song)
{
    if (song & ARCADE)
        arcade_line(song - ARCADE);
    else
        main_play_sound(0, 1, song);
}

void coach_says(s32 song, s32 quiet)
{
    if (SHARED_COACH) {
        if (song == CHECK_POSITION)
            play_voice(song);
        return;
    }
    COACH.quiet = quiet;
    COACH.hold = 4;                 /* until the sound driver says that he speaks */
    if (main_coach_speaking())
        COACH.next = song + 1;
    else
        begin(song);
}

/* 1 if that place is close ahead, by the way the player moves. The arcade asks for 16 metres along the course; the sum of
 * both ways is up to 22 for that */
static s32 is_ahead(const Car *me, s32 x, s32 z)
{
    s32 dx = x - me->x, dz = z - me->z;

    return (dx < 0 ? -dx : dx) + (dz < 0 ? -dz : dz) < METRES(22)
        && MIDDLE(dx) * MIDDLE(me->move_x) + MIDDLE(dz) * MIDDLE(me->move_z) > 0;
}

/* 1 at the one place of this lap where he looks for it, with a car close ahead. The player has just come to the sector */
static s32 can_take_him(const Car *me, s32 player)
{
    const AiCar *car = AI_CARS_FIRST;
    s32 n, lap = PLAYER_RECORDS[player].lap, left = RACE_LAPS - lap;

    if (!COURSE)
        n = TAKE_HIM_BY_LAPS_LEFT[left < 0 ? 0 : left > 15 ? 15 : left];
    else
        n = (COURSE == 2 ? left == 1 : !(lap & 1)) ? TAKE_HIM_AT[COURSE] : 0;
    if (!n || me->sector != n)
        return 0;
    if (TWO_PLAYER && is_ahead(me, CARS[!player].x, CARS[!player].z))
        return 1;
    for (n = RIVALS_ON ? AI_CAR_COUNT : 0; n > 0; n--, car++)
        if (is_ahead(me, car->x, car->z))
            return 1;
    return 0;
}

/* The arcade's test (0x14BC4): 1 if one of the player's rear corners is inside that car's outline. It looks at the front ones
 * first, and the first corner inside decides */
static s32 rear_touched(const Car *me, s32 x, s32 z, s32 heading)
{
    s32 dx = me->x - x, dz = me->z - z, across, along, sin, cos, a, b, n;

    if ((unsigned)(dx + METRES(6)) > METRES(12) || (unsigned)(dz + METRES(6)) > METRES(12))
        return 0;
    dx >>= 8;
    dz >>= 8;
    sin = sine(heading) >> 2;
    cos = cosine(heading) >> 2;
    across = dx * cos + dz * sin;
    along = dz * cos - dx * sin;
    sin = sine(heading - me->heading) >> 2;
    cos = cosine(heading - me->heading) >> 2;
    for (n = 0; n < 4; n++) {
        a = n & 1 ? HALF_WIDTH : -HALF_WIDTH;
        b = n < 2 ? HALF_LENGTH : -HALF_LENGTH;
        dx = across + a * cos + b * sin;
        dz = along - a * sin + b * cos;
        if ((dx < 0 ? -dx : dx) < HALF_WIDTH << 14 && (dz < 0 ? -dz : dz) < HALF_LENGTH << 14)
            return n >= 2;
    }
    return 0;
}

void coach_touch(void)
{
    const AiCar *car;
    const Car *me;
    s32 n, i, rear;

    for (n = 0; n <= TWO_PLAYER; n++) {
        me = &CARS[n];
        if (SHARED_COACH || !(me->events & TOUCH_CAR) || me->flip)
            continue;
        rear = TWO_PLAYER && rear_touched(me, CARS[!n].x, CARS[!n].z, CARS[!n].heading);
        for (i = RIVALS_ON ? AI_CAR_COUNT : 0, car = AI_CARS_FIRST; i > 0 && !rear; i--, car++)
            rear = rear_touched(me, car->x, car->z, car->heading);
        if (rear)
            COACH.of[n].touched = 1;
    }
}

/* The arcade's: what there is to say of a wall or a car that touched the player's, or 0. Any touch of a wall counts,
 * and a car's on the player's rear. (The arcade wants a wall for two of its ticks, about one of ours) */
static s32 touched(const Car *me, Follow *of)
{
    s32 car = of->touched;

    of->touched = 0;
    if (car)
        return COURSE == 1 || COURSE == 2 ? LOOK_OUT_BEHIND : GUARD_THE_BUMPER;
    return me->events & TOUCH_SIDES && !(me->events & TOUCH_CAR) ? EASY_ON_THE_CAR : 0;
}

/* What there is to say of the place on the course and how the car goes there, or -1. "Great driving" only until the first time
 * extension: DUSA keeps him quiet for a minute after each at Seaside, the one course with such a place */
static s32 place(const Car *me, s32 player)
{
    const Place *p;

    for (p = PLACES; p != PLACES + sizeof PLACES / sizeof *PLACES; p++) {
        if (p->sector != me->sector || p->course != COURSE)
            continue;
        if (p->song == MELT_THE_TYRES ? me->kmh >= 200 && me->rear_slip >= 0x1800
            : p->song == GREAT_DRIVING ? me->kmh >= 240 && !COACH.extended
            : p->song == LOOKING_GOOD ? !COACH.of[player].was && !me->scrape_ticks && PLAYER_RECORDS[player].lap & 1
            : me->y > METRES(10))
            return p->song;
    }
    return -1;
}

/* 1 if the car two places ahead is near: 2 of the arcade's segments of 8 metres at most, and the player has just come to one.
 * The arcade's list of places goes round, so for the first two it is one behind, which passes too */
static s32 two_ahead(const Car *me)
{
    const AiCar *car = AI_CARS_FIRST;
    s32 n, dx, dz, found = 0;

    if (me->place <= 2)
        return 1;
    for (n = AI_CAR_COUNT; n > 0; n--, car++) {
        dx = car->x - me->x;
        dz = car->z - me->z;
        if ((unsigned)(dx + METRES(23)) > METRES(46) || (unsigned)(dz + METRES(23)) > METRES(46)
            || car->lap <= PLAYER_RECORDS[0].lap)
            continue;
        dx >>= 8;
        dz >>= 8;
        if (dx * dx + dz * dz < (23 << 8) * (23 << 8) && dx * MIDDLE(me->move_x) + dz * MIDDLE(me->move_z) > 0)
            found++;
    }
    return found >= 2;
}

/* The arcade's conditions (0x19910-0x19A80) */
static s32 arcade_when(const Car *me, s32 when)
{
    switch (when) {
    case FAST: return me->kmh >= 260;
    case SLOW: return me->kmh <= 100;
    case SLIDING: return me->wheelspin_ticks;
    case TWO_AHEAD: return two_ahead(me);
    case RED_LINE: return me->kmh >= 180 && me->rpm >= 7800;
    case LAST: return me->place > AI_CAR_COUNT;
    case PLACE: return me->place <= 9;
    }
    return 1;
}

/* 1 if he begins a line of the arcade's for the place the player has come to */
static s32 arcade_place(const Car *me)
{
    const ArcadePlace *p;
    s32 left = RACE_LAPS - PLAYER_RECORDS[0].lap, lap = 1;

    if (!arcade_has(STAY_LOW) || !RIVALS_ON || left < 0 || COACH.adds)
        return 0;
    for (left = left > 15 ? 15 : left; left; left--)
        lap += lap;
    for (p = ARCADE_PLACES; p != ARCADE_PLACES + sizeof ARCADE_PLACES / sizeof *ARCADE_PLACES; p++)
        if (p->course == COURSE && p->sector == me->sector && p->laps_left & lap && arcade_when(me, p->when)) {
            if (p->line == PLENTY_OF_GAS) {             /* the arcade begins this one 100 of its ticks late */
                COACH.add = ARCADE + PLENTY_OF_GAS;
                COACH.adds = COACH.hold = ARCADE_TICKS(100);
            } else
                arcade_line(p->line == RUNNING ? RUNNING + me->place - 1 : p->line);
            return 1;
        }
    return 0;
}

void coach_goal(void)
{
    stop_sounds();
    if (CARS[0].place == 1 && arcade_has(NEW_WINNER))
        arcade_line(NEW_WINNER);
}

void coach_start(void)
{
    s32 n;

    if (SHARED_COACH) {
        play_voice(UNDER_WAY);
        return;
    }
    for (n = 0; n < 2; n++) {
        COACH.of[n].wrong_way = COACH.of[n].was = COACH.of[n].mishap = COACH.of[n].touched = 0;
        COACH.of[n].sector = 0;
    }
    COACH.add = UNDER_WAY;
    COACH.next = COACH.count = COACH.last_lap = COACH.hold = COACH.extended = 0;
    COACH.quiet = TICKS(80);
    COACH.adds = TICKS(20);
}

/* Once a tick: the line that waits, and what follows "Go!" and "Time extension". 1 if he said something */
static s32 follow_up(void)
{
    s32 song;

    if (COACH.quiet)
        COACH.quiet--;
    if (COACH.hold)
        COACH.hold--;
    if (COACH.next && !main_coach_speaking()) {
        begin(COACH.next - 1);
        COACH.next = 0;
        COACH.hold = 4;
    }
    if (COACH.adds && !COACH.next && --COACH.adds == 0) {
        song = COACH.add;
        COACH.add = 0;
        if (song) {
            coach_says(song, TICKS(40));
            return 1;
        }
        COACH.quiet = TICKS(100);
    }
    return 0;
}

void coach_step(s32 player)
{
    const Car *me = &CARS[player];
    Follow *of = &COACH.of[player];
    s32 linked = SHARED_MODE >= 3, trouble = 0, over, hard, song, came;

    if (SHARED_COACH || (linked && player != SHARED_LINK_PLAYER))
        return;
    if ((linked || !player) && follow_up())
        return;

    came = of->sector != (u8)me->sector;
    of->sector = me->sector;
    if (me->flip)
        trouble |= FLIP;
    if (me->spin_out)
        trouble |= SPIN;
    if (me->impact_ticks)
        trouble |= WALL;
    over = of->was & ~trouble;
    hard = trouble & ~of->was & WALL;
    of->was = trouble;
    if (over & SPIN && me->speed > 0x1AAAA)             /* 180 km/h */
        of->mishap = NICE_RECOVERY;
    if (over & FLIP)
        of->mishap = CLOCK_TICKS & 1 && arcade_has(ALL_OVER_THE_TRACK) ? ARCADE + ALL_OVER_THE_TRACK : ARE_YOU_ALL_RIGHT;

    /* As often as the arcade. With one player wrong_way_step says it the first time */
    if (!WRONG_WAY_SIGN[player][0])
        of->wrong_way = 0;
    else if (++of->wrong_way == (TWO_PLAYER ? 1 : ARCADE_TICKS(151))) {
        coach_says(WRONG_WAY, TICKS(40));
        return;
    } else if (of->wrong_way > ARCADE_TICKS(151))
        of->wrong_way = 0;

    song = touched(me, of);
    /* the arcade's coach is silent for the last 4 seconds of the clock */
    if (!STEERING_ALLOWED[player] || me->events & 8 || (u16)(RACE_CLOCK - 1) < 3)
        return;
    if (came && !main_coach_speaking() && arcade_place(me)) {
        COACH.quiet = TICKS(60);
        return;
    }
    if (song && !COACH.hold && !main_coach_speaking()) {
        coach_says(song, TICKS(60));
        COACH.hold = song == EASY_ON_THE_CAR ? ARCADE_TICKS(121) : ARCADE_TICKS(91);
        return;
    }
    if (hard)
        of->mishap = EASY_ON_THE_CAR;
    song = of->mishap;
    if (song && !COACH.hold && !main_coach_speaking()) {
        of->mishap = 0;
        coach_says(song, TICKS(60));
        return;
    }
    if (came && !COACH.hold && can_take_him(me, player) && !main_coach_speaking()) {
        coach_says(TAKE_HIM, TICKS(60));
        return;
    }
    if (COACH.quiet)
        return;
    song = place(me, player);
    if (song >= 0)
        coach_says(song, TICKS(60));
}

/* A lap is done: song is the call for it, or 0. DUSA's calls it here where no checkpoint gave time, and the first of two
 * players brings the call */
void coach_lap(s32 song, const Record *record)
{
    if (SHARED_COACH) {
        if (RACE_LAPS - record->lap == 1)
            song = CCE_TWO_LAPS;
        if (song)
            play_voice(song);
        else if (!SHARED_MODE && record->lap < RACE_LAPS)
            play_voice(TIME_EXTENSION);
        return;
    }
    if (SHARED_MODE && song > COACH.last_lap) {
        COACH.last_lap = song;
        coach_says(song, TICKS(60));
    }
}

void coach_time(Record *record)
{
    s32 done, left;

    if (SHARED_COACH) {
        if (record->section)
            play_voice(!(RACE_CLOCK & 1) && record->lap ? TERRIFIC : TIME_EXTENDED);
        return;
    }
    done = record->lap + !record->section;
    left = RACE_LAPS + 1 - done;
    COACH.add = 0;
    COACH.extended = 1;
    if (COURSE < 3) {
        COACH.count = left > LAST_LAPS[COURSE] ? -1 : COACH.count + 1;
        if ((u8)(COACH.count - 1) < 8)
            COACH.add = ADDS[COURSE][COACH.count - 1];
        /* the arcade's (0x280538C), where DUSA has another line or none */
        if (!COURSE && left == 2 && arcade_has(TWO_LAPS_TO_GO))
            COACH.add = ARCADE + TWO_LAPS_TO_GO;
        if ((COURSE ? COURSE == 2 && COACH.count == 3 : left == 8) && arcade_has(PLENTY_OF_GAS))
            COACH.add = ARCADE + PLENTY_OF_GAS;
    } else if (!record->section) {
        COACH.count = 0;
        COACH.add = left == 7 ? SEVEN_LAPS : left == 5 ? FIVE_LAPS : 0;
    } else if (++COACH.count == 1)
        COACH.add = record->lap & 1 ? TERRIFIC : TIME_EXTENDED;
    if (left == 1 && !COACH.last_lap) {
        COACH.last_lap = 1;
        COACH.adds = TICKS(80);
        coach_says(FINAL_LAP, TICKS(80));
        return;
    }
    COACH.adds = TICKS(20);
    coach_says((done + 1) * 2 <= RACE_LAPS + 1 ? TIME_EXTENSION : TIME_EXTENSION_2, TICKS(1200));
}

/* CCE's 0603DCDC-0603DD0C and 0603DEBC-0603DEFB: "You can take him", for a computer's car that comes near after an overtaking.
 * Once a place: the player comes up to a slower car a lap ahead while in the first ten. n is the player's byte of the pairs */
void coach_near(const u8 *car, const Car *me, s32 n)
{
    const u8 *player = (const u8 *)me;

    if (!SHARED_COACH || car[0x9A + n] != 2 || car[0x98 + n] != 3 || AI_PLACE_WAS == player[0x1CA])
        return;
    AI_PLACE_WAS = player[0x1CA];
    if (*(const u16 *)(player + 0x1BA) + 1 == (s8)car[0x95] && player[0x1CA] < 10 && !(me->events & 8)
        && me->kmh >= ((const AiCar *)car)->kmh)
        main_play_sound(0, 1, TAKE_HIM);
}
