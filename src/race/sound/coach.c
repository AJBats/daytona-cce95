/* Ultimate, coach: ours, not in CCE.
 * The coach speaks when DUSA's did, with DUSA's recordings (tools/coach_convert.py). docs/coach.md has each line,
 * what brings it, and DUSA's addresses.
 *
 * coach_start  the race's first tick; "And they're underway" follows a second later
 * coach_step   each tick of a race with one player: what he says about the driving
 * coach_time   at each checkpoint that gives time: the announcer, and what the coach adds a second later
 * coach_says   any line, and how long he then keeps quiet about the driving. While he still speaks it waits
 *
 * National Park and Desert City aren't in DUSA: there CCE's own moments stay for the laps, the extra time, a slide
 * and a corner taken well. So do all of CCE's with two players on one console.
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

/* The player's car (src/race/names.s) */
typedef struct {
    s32 x, y, z;
    u8 pad0c[0x24 - 0x0C];
    s32 speed;                  /* +0x24, metres a tick, 16.16 */
    u8 pad28[0x30 - 0x28];
    s32 events;                 /* +0x30 */
    s32 kmh;                    /* +0x34 */
    u8 pad38[0x68 - 0x38];
    s32 rear_slip;              /* +0x68 */
    u8 pad6c[0xB0 - 0x6C];
    s32 spin_out, flip;         /* +0xB0, ticks left */
    u8 padb8[0x108 - 0xB8];
    s32 move_x, move_z;         /* +0x108, what the tick moved it by */
    u8 pad110[0x170 - 0x110];
    s16 impact_ticks;           /* +0x170, after hitting a wall */
    u8 pad172[0x190 - 0x172];
    s16 scrape_ticks;           /* +0x190 */
    u8 pad192[0x1A4 - 0x192];
    u16 sector;                 /* +0x1A4 */
} Car;

/* A computer's car */
typedef struct {
    s32 x, y, z;
    u8 pad0c[0x48 - 0x0C];
    s16 kmh;                    /* +0x48, and its fraction */
    u8 pad4a[0x100 - 0x4A];
} AiCar;

typedef struct {
    u8 pad00[1];
    u8 section;                 /* 0 at the finish line */
    u8 pad02[6];
    u16 lap;                    /* the laps done; at the line coach_time comes before it counts */
} Record;

/* 16 bytes of ram.s */
extern struct {
    s16 quiet;                  /* ticks before he speaks of the driving again */
    s16 wrong_way;              /* ticks the wrong way */
    u8 adds;                    /* ticks to what he adds to "Go!" or "Time extension" */
    s8 count;                   /* the checkpoints of the last laps so far */
    u8 last_lap;                /* 1 once the last lap was called */
    u8 wall;                    /* ticks to what he says of a wall hit */
    u8 ahead, behind;           /* looks before "You can take him", before a warning of a car behind */
    u8 next;                    /* the line that waits for the one he says, plus 1 */
    u8 was;                     /* the last tick's trouble */
    u8 tick;
    u8 mishap;                  /* the line about one that is over, until he may speak */
    u8 under_way;               /* 1 once "And they're underway" was said */
} COACH asm("COACH");
/* Looks, one every 4 ticks, between two warnings of a car behind: 30 seconds. Without it a slow lap is all warnings */
#define BEHIND_AGAIN 225
enum { FLIP = 1, SPIN = 2, WALL = 4 };

extern s8 TWO_PLAYER asm("TWO_PLAYER"), COURSE asm("COURSE"), FIRST_VOICE_DONE asm("FIRST_VOICE_DONE");
extern s8 WRONG_WAY_SIGN asm("WRONG_WAY_SIGN"), STEERING_ALLOWED asm("STEERING_ALLOWED"), RIVALS_ON asm("RIVALS_ON");
extern s8 AI_CAR_COUNT asm("AI_CAR_COUNT");
extern Car *CAMERA_CAR asm("CAMERA_CAR");
extern AiCar *AI_CARS_FIRST asm("AI_CARS_FIRST");
extern Record PLAYER_RECORDS asm("PLAYER_RECORDS");
extern u16 RACE_CLOCK asm("RACE_CLOCK");
extern u16 RACE_LAPS asm("RACE_LAPS");               /* the race's laps less 1 */
extern s32 main_coach_speaking(void) asm("main_coach_speaking");
extern void main_play_sound(s32 control, s32 bank, s32 song) asm("main_play_sound");
void coach_start(void) asm("coach_start");
void coach_step(void) asm("coach_step");
void coach_time(Record *) asm("coach_time");
void coach_says(s32 song, s32 quiet) asm("coach_says");

/* DUSA's places on its three courses, in this game's sectors, and what may be said there */
typedef struct {
    u8 course, sector, song;
} Place;
static const Place PLACES[] = {
    {0, 37, MELT_THE_TYRES}, {0, 77, LOOKING_GOOD}, {0, 102, MELT_THE_TYRES},
    {1, 45, MELT_THE_TYRES}, {1, 58, LOOKING_GOOD}, {1, 70, MELT_THE_TYRES}, {1, 84, MELT_THE_TYRES},
    {1, 95, MELT_THE_TYRES}, {1, 115, MELT_THE_TYRES}, {1, 117, OFF_THE_TRACK}, {1, 118, OFF_THE_TRACK},
    {2, 63, GREAT_DRIVING}, {2, 82, MELT_THE_TYRES}, {2, 110, GREAT_DRIVING}, {2, 207, LOOKING_GOOD},
    {2, 239, MELT_THE_TYRES},
};

/* What he adds at each checkpoint of the last 8, 4 and 2 laps, by course and count from 1; 0 nothing.
 * The constants are an even number of bytes, as tools/driving_test.py reads them */
static const u8 LAST_LAPS[4] = {8, 4, 2};
static const u8 ADDS[3][8] = {
    {SEVEN_LAPS, TIME_EXTENDED, FIVE_LAPS, TIME_EXTENDED, GREAT_DRIVING, TIME_EXTENDED},
    {TIME_EXTENDED, 0, TIME_EXTENDED, 0, 0, TERRIFIC},
    {0, 0, 0, 0, 0, 0, 0, LOOKING_GOOD},
};

void coach_says(s32 song, s32 quiet)
{
    COACH.quiet = quiet;
    if (!TWO_PLAYER && main_coach_speaking())
        COACH.next = song + 1;
    else
        main_play_sound(0, 1, song);
}

/* What there is to say of the cars around, or 0. DUSA looks 5 metres ahead of the car */
static s32 cars_around(const Car *me)
{
    const AiCar *car = AI_CARS_FIRST, *behind = 0;
    s32 n, ahead = 0;

    for (n = AI_CAR_COUNT; n > 0; n--, car++) {
        s32 dx = car->x - me->x, dz = car->z - me->z;
        s32 far = (dx < 0 ? -dx : dx) + (dz < 0 ? -dz : dz);
        if (far >= METRES(40))
            continue;
        /* ahead or behind, by the way the player moves */
        dx = MIDDLE(dx) * MIDDLE(me->move_x) + MIDDLE(dz) * MIDDLE(me->move_z);
        if (dx > 0) {
            if (++ahead == 2) {
                if (COACH.ahead)
                    COACH.ahead--;
                else if (me->kmh >= car->kmh) {
                    COACH.ahead = TICKS(10) / 4;
                    return TAKE_HIM;
                }
                return 0;
            }
        } else if (dx < 0 && far < METRES(30))
            behind = car;
    }
    if (COACH.behind)
        COACH.behind--;
    else if (behind) {
        n = behind->kmh - me->kmh;
        if (n >= 0) {
            COACH.behind = BEHIND_AGAIN;
            return n < 40 ? LOOK_OUT_BEHIND : GUARD_THE_BUMPER;
        }
    }
    return 0;
}

/* What there is to say of the place on the course and how the car goes there, or -1 */
static s32 place(const Car *me)
{
    const Place *p;

    for (p = PLACES; p != PLACES + sizeof PLACES / sizeof *PLACES; p++) {
        if (p->sector != me->sector || p->course != COURSE)
            continue;
        if (p->song == MELT_THE_TYRES ? me->kmh >= 200 && me->rear_slip >= 0x1800
            : p->song == GREAT_DRIVING ? me->kmh >= 240
            : p->song == LOOKING_GOOD ? !COACH.was && !me->scrape_ticks && PLAYER_RECORDS.lap & 1
            : me->y > METRES(10))
            return p->song;
    }
    return -1;
}

void coach_start(void)
{
    COACH.wrong_way = 0;
    COACH.mishap = COACH.next = COACH.count = COACH.under_way = COACH.last_lap = COACH.wall = COACH.behind = COACH.was = 0;
    COACH.ahead = TICKS(80) / 4;
    COACH.quiet = TICKS(80);
    COACH.adds = TICKS(20);
    if (TWO_PLAYER)
        coach_says(UNDER_WAY, 0);
}

void coach_step(void)
{
    const Car *me = CAMERA_CAR;
    s32 trouble = 0, over, song;

    if (TWO_PLAYER)
        return;
    if (!FIRST_VOICE_DONE)
        return;

    if (COACH.next && !main_coach_speaking()) {
        main_play_sound(0, 1, COACH.next - 1);
        COACH.next = 0;
    }
    if (COACH.adds && !COACH.next && --COACH.adds == 0) {
        if (!COACH.count && !COACH.last_lap)            /* before the first checkpoint that counts */
            song = COACH.under_way++ ? 0 : UNDER_WAY;
        else
            song = COURSE < 3 && (u8)(COACH.count - 1) < 8 ? ADDS[COURSE][COACH.count - 1] : 0;
        if (song) {
            coach_says(song, TICKS(40));
            return;
        }
        COACH.quiet = TICKS(100);
    }

    if (me->flip)
        trouble |= FLIP;
    if (me->spin_out)
        trouble |= SPIN;
    if (me->impact_ticks)
        trouble |= WALL;
    over = COACH.was & ~trouble;
    if (COACH.wall) {
        if (--COACH.wall == 0)
            COACH.mishap = EASY_ON_THE_CAR;
    } else if (trouble & ~COACH.was & WALL)
        COACH.wall = TICKS(5);
    COACH.was = trouble;
    if (over & SPIN && me->speed > 0x1AAAA)             /* 180 km/h */
        COACH.mishap = NICE_RECOVERY;
    if (over & FLIP)
        COACH.mishap = ARE_YOU_ALL_RIGHT;

    /* wrong_way_step says it at once; here again, as often as DUSA */
    if (!WRONG_WAY_SIGN)
        COACH.wrong_way = 0;
    else if (++COACH.wrong_way == TICKS(64)) {
        COACH.wrong_way = 0;
        coach_says(WRONG_WAY, TICKS(40));
        return;
    }

    if (COACH.quiet) {
        COACH.quiet--;
        return;
    }
    if (!STEERING_ALLOWED || me->events & 8)
        return;
    song = COACH.mishap;
    COACH.mishap = 0;
    if (!song && RIVALS_ON && !(++COACH.tick & 3))
        song = cars_around(me);
    if (!song)
        song = place(me);
    if (song >= 0)
        coach_says(song, TICKS(60));
}

void coach_time(Record *record)
{
    s32 done, left;

    if (TWO_PLAYER || COURSE >= 3) {                /* CCE's */
        if (record->section)
            coach_says(!(RACE_CLOCK & 1) && record->lap ? TERRIFIC : TIME_EXTENDED, TICKS(60));
        return;
    }
    done = record->lap + !record->section;
    left = RACE_LAPS + 1 - done;
    COACH.count = left > LAST_LAPS[COURSE] ? -1 : COACH.count + 1;
    if (left == 1 && !COACH.last_lap) {
        COACH.last_lap = 1;
        COACH.adds = TICKS(80);
        coach_says(FINAL_LAP, TICKS(80));
        return;
    }
    COACH.adds = TICKS(20);
    coach_says((done + 1) * 2 <= RACE_LAPS + 1 ? TIME_EXTENSION : TIME_EXTENSION_2, TICKS(1200));
}
