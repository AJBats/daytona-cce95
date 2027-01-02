/* Ultimate, game_over_letters: ours, in place of CCE's swinging letters.
 * The eight letters of GAME OVER dance as the arcade's do, to DUSA's jingle, "G,A,M,E,O,V,E,R" (CD track 20 here). There are two dances.
 * When time runs out each letter comes flying to its place, turns, and they all spin. When the race is done they come to the
 * other side, mirrored, cross over, and change places as they turn. tools/game_over_letters.py checks them against the arcade's.
 *
 * results_sounds            before the results show: brings the announcer's words for this place, and sends the drive to the
 *                           jingle, to wait there while they are spoken
 * game_over_letters_start   before the jingle is asked for
 * game_over_letters_step    each tick: moves the letters to where the CD is in the jingle, and draws them
 * game_over_letters_finish  puts them all at rest, for the fade
 *
 * Each letter sets off a little before its beat and is there as it is sung. (95, on the Saturn, has them a beat late: G comes with
 * "A".) The first beat is the track's very start, so the drive starts in the silence before it. It takes a while to start, and not
 * always the same, so the CD's own place is the clock, from where the disc's table of contents says the track starts. With no
 * music to follow (the CD's music off, or a drive that doesn't answer) the letters start by themselves.
 *
 * tools/build_race.py compiles this into build/race/game_over_letters.s, which race.s includes. */

typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef int s32;

#define JINGLE 20
#define SECTORS_A_SECOND 75
/* The jingle is started this many sectors before its music, in the silence between the tracks: the first letter sets off before the
 * first beat, so that it is there on it */
#define LEAD 30
/* Ticks of the race program, 30 a second. The jingle is asked for so that it sounds 3.3 s after the announcer's "You placed"
 * began, as in 95: they have said the place by then */
#define JINGLE_AT 84
/* From there, before the letters start without music */
#define NO_MUSIC 60

/* The arcade moves the letters 57.5 times a second. Its beat is 0.4805 s and ours 0.4915 s, so this many of its steps go by in a
 * second of the track: 150 half sectors, 56.25 steps. The track's first beat is at its start, and STEPS_BEFORE have been made
 * when the clock is there: the arcade's, and what a picture of ours takes to show */
#define STEP_AT(clock) (((clock) * 3 + STEPS_BEFORE * 8) >> 3)
#define STEPS_BEFORE 14
#define REST_AT 440

#define CD_PAUSED 1
#define CD_PLAYS 3

/* The middle of the row */
#define X 160
#define Y 149
/* 16.16: a letter's half width and half height, how far behind 0 the eye is, and what makes 32 by 24 dots of a letter at rest */
#define HALF_WIDTH 3368
#define HALF_HEIGHT 2526
#define EYE 58982
#define SCALE 467
#define REST_DEPTH 39322

typedef struct {
    u8 state;                   /* the drive's, low 4 bits */
    u8 pad1[3];
    u8 flags, control, track, index;
    s32 sector;                 /* on the disc */
} CdStatus;

typedef struct {
    s32 kind;                   /* 1: a sector, 2: a track and an index */
    union {
        s32 sector;
        struct {
            u8 track, index;
        } in;
    } at;
} CdPlace;

typedef struct {
    CdPlace from, to;           /* of a sector: to is how many */
    u8 repeat, pad[3];
} CdPlay;

extern struct {
    s32 track_start;            /* the disc's sector, 0: not known */
    s32 x[8], depth[8];         /* 16.16 */
    s16 turn[8], spin[8];       /* in the picture, and round the upright middle; 0x10000 is once round */
    s16 waited;                 /* ticks since the jingle was asked for */
    s16 clock;                  /* half sectors from the track's start, NOT_YET before */
    s16 step;                   /* of the arcade's, the next */
    s8 finished;
    u8 jingle_in;               /* ticks until the jingle is asked for, 0: it has been */
    u8 done;                    /* the race is, time didn't run out */
} LETTERS asm("LETTER_DANCE");
#define NOT_YET (-0x4000)

extern s32 laps_done(void) asm("laps_done");
extern u8 RACE_PLACE asm("RACE_PLACE");
extern char SOUND_NAME[9] asm("main_goal_snd_name");
extern s32 TOC[102] asm("SCREEN_FILE");         /* RESULT.BIN has been handed out by then */
extern void main_load_sounds(s32 set) asm("main_load_sounds");
extern s32 main_cd_seek(const CdPlace *) asm("main_cd_seek");
extern s32 main_cd_get_toc(s32 *) asm("main_cd_get_toc");
extern s32 main_cd_play(const CdPlay *) asm("main_cd_play");
extern void main_play_cd_once(s32 track) asm("main_play_cd_once");
extern void main_set_cd_volume(s32 volume) asm("main_set_cd_volume");
extern u8 CD_MUSIC_ON asm("main_cd_music_on"), CD_FADE_STATE asm("main_cd_fade_state");
extern u8 CD_TRACK asm("main_cd_track"), CD_TRACK_REPEAT asm("main_cd_track_repeat");
extern s32 sine(s32) asm("sine"), cosine(s32) asm("cosine");       /* 16.16 */
extern u8 PICTURES[8][0x180] asm("GAME_OVER_PICTURES");     /* 32 by 24 dots of 4 bits */
extern s32 main_cd_get_status(CdStatus *) asm("main_cd_get_status");
extern void draw_flat_picture(s32 picture, s32 colour, s32 size, const s16 *corners) asm("draw_flat_picture");
void results_sounds(void) asm("results_sounds");
void game_over_letters_start(void) asm("game_over_letters_start");
s32 game_over_letters_step(void) asm("game_over_letters_step");
void game_over_letters_finish(void) asm("game_over_letters_finish");

void results_sounds(void) {
    s32 tens = 0, ones = RACE_PLACE;
    CdPlace jingle;

    while (ones >= 10) {
        ones -= 10;
        tens++;
    }
    /* G08.SND, in GOAL.SND's place */
    SOUND_NAME[1] = '0' + tens;
    SOUND_NAME[2] = '0' + ones;
    SOUND_NAME[3] = '.';
    SOUND_NAME[4] = 'S';
    SOUND_NAME[5] = 'N';
    SOUND_NAME[6] = 'D';
    SOUND_NAME[7] = 0;
    main_load_sounds(7);

    jingle.kind = 2;
    jingle.at.in.track = JINGLE;
    jingle.at.in.index = 1;
    main_cd_seek(&jingle);
    LETTERS.jingle_in = JINGLE_AT;
}

/* The linked race asks for the jingle itself, right after this */
void game_over_letters_start(void) {
    CdPlace before;
    s32 n;

    LETTERS.track_start = 0;
    if (main_cd_get_toc(TOC) == 0) {
        LETTERS.track_start = TOC[JINGLE - 1] & 0xFFFFFF;
        if (LETTERS.jingle_in) {
            before.kind = 1;
            before.at.sector = LETTERS.track_start - LEAD;
            main_cd_seek(&before);
        }
    }
    for (n = 0; n < 8; n++) {
        LETTERS.x[n] = 0;
        LETTERS.depth[n] = -2621;
        LETTERS.turn[n] = LETTERS.spin[n] = 0;
    }
    LETTERS.step = 0;
    LETTERS.waited = 0;
    LETTERS.clock = NOT_YET;
    LETTERS.finished = 0;
    LETTERS.done = laps_done();
}

void game_over_letters_finish(void) {
    LETTERS.finished = 1;
    LETTERS.jingle_in = 0;
}

/* main_play_cd_once from LEAD before the track's start. 0: the drive isn't there yet */
static s32 start_jingle(const CdStatus *cd) {
    CdPlay play;

    if (!LETTERS.track_start || !CD_MUSIC_ON) {
        main_play_cd_once(JINGLE);
        return 1;
    }
    if ((cd->state & 15) != CD_PAUSED)
        return 0;
    CD_FADE_STATE = 0;
    main_set_cd_volume(6);
    CD_TRACK = JINGLE;
    CD_TRACK_REPEAT = 0;
    play.from.kind = play.to.kind = 1;
    play.from.at.sector = LETTERS.track_start - LEAD;
    play.to.at.sector = (TOC[JINGLE] & 0xFFFFFF) - LETTERS.track_start;
    play.repeat = 0;
    return main_cd_play(&play) == 0;
}

/* How many of the arcade's steps are to have been made */
static s32 steps_due(void) {
    CdStatus cd;
    s32 known;

    if (LETTERS.finished)
        return REST_AT;
    if (LETTERS.jingle_in > 1) {
        LETTERS.jingle_in--;
        return 0;
    }
    known = main_cd_get_status(&cd) == 0;
    if (LETTERS.jingle_in && known && start_jingle(&cd)) {
        LETTERS.jingle_in = 0;
        return 0;
    }
    if (!LETTERS.jingle_in && known && (cd.state & 15) == CD_PLAYS) {
        if (!LETTERS.track_start && cd.track == JINGLE && cd.index == 1)
            LETTERS.track_start = cd.sector;
        if (LETTERS.track_start && cd.sector >= LETTERS.track_start - LEAD && cd.sector < LETTERS.track_start + 30 * SECTORS_A_SECOND) {
            LETTERS.clock = (cd.sector - LETTERS.track_start) * 2;
            return STEP_AT(LETTERS.clock);
        }
    }
    if (LETTERS.clock != NOT_YET)
        LETTERS.clock += SECTORS_A_SECOND * 2 / 30;
    else if (++LETTERS.waited > NO_MUSIC)
        LETTERS.clock = -LEAD;
    else
        return 0;
    return STEP_AT(LETTERS.clock);
}

static const s16 HOME[8] = {-29491, -21299, -13107, -4915, 4915, 13107, 21299, 29491};
/* Time ran out: how each letter is turned */
static const s16 TURNED[8] = {0x4000, 0x3800, 0x3000, 0x2800, 0x2000, 0x1800, 0x1000, -0x4000};
/* The race is done: whose place each letter goes to, and its turn there */
static const u8 SWAP[2][8] = {{1, 2, 0, 4, 3, 7, 5, 6}, {2, 0, 1, 3, 4, 6, 7, 5}};
static const s16 SWAP_TURNED[2][8] = {
    {0x4000, 0x4000, -0x4000, 0x4000, -0x4000, 0x4000, 0x4000, -0x4000},
    {0x7FFF, -0x4000, 0, 0, 0, 0x7FFF, -0x4000, 0}
};

/* One of the arcade's (its 00223FB0 to 00224108): each letter goes an eighth of the way to where it is to be, and a quarter of the
 * turn. Letter n comes from step 27n on, and turns from 215 + 15n on; from 337 all move together, every 25 steps */
static void step(s32 k) {
    s32 n;

    for (n = 0; n < 8; n++) {
        s32 x = HOME[n], depth = REST_DEPTH, turn = 0, spin = 0, held = 0;

        if (k == 0) {
            x *= 2;             /* this one step goes a quarter of the way */
            depth = 2621;
        } else if (k <= 337) {
            if (LETTERS.done) {
                if (k <= 215 + 15 * n) {
                    x = -x;
                    spin = -0x8000;
                }
            } else if (k > 215 + 15 * n)
                turn = TURNED[n];
            if (k <= 27 * n || (k > 215 && !LETTERS.done))
                held = 1;
        } else if (k <= 412) {
            s32 second = k > 362 && k <= 387;

            if (LETTERS.done) {
                x = HOME[SWAP[second][n]];
                turn = SWAP_TURNED[second][n];
            } else
                spin = second ? 0x7FFF : 0x4000;
        }
        if (!held) {
            LETTERS.x[n] += (x - LETTERS.x[n]) >> 3;
            LETTERS.depth[n] += (depth - LETTERS.depth[n]) >> 3;
        }
        LETTERS.turn[n] += (turn - LETTERS.turn[n]) >> 2;
        LETTERS.spin[n] += (spin - LETTERS.spin[n]) >> 2;
    }
}

/* To the nearest. below is more than 0 */
static s32 divided(s32 above, s32 below) {
    unsigned left = (above < 0 ? -above : above) + (below >> 1), rest = 0;

    asm("div0u\n\t.rept 32\n\trotcl %0\n\tdiv1 %2,%1\n\t.endr\n\trotcl %0" : "+r"(left), "+r"(rest) : "r"(below) : "t");
    return above < 0 ? -(s32)left : (s32)left;
}

/* r0 = 1 when they have come to rest */
s32 game_over_letters_step(void) {
    s32 due = steps_due();
    s32 n, i;

    if (due > REST_AT)
        due = REST_AT;
    while (LETTERS.step < due)
        step(LETTERS.step++);
    for (n = 7; n >= 0; n--) {
        s32 turn_sin, turn_cos, spin_sin, spin_cos;
        s16 corners[8];

        if (LETTERS.depth[n] <= 0)
            continue;
        turn_sin = sine(LETTERS.turn[n]);
        turn_cos = cosine(LETTERS.turn[n]);
        spin_sin = sine(LETTERS.spin[n]);
        spin_cos = cosine(LETTERS.spin[n]);
        for (i = 0; i < 4; i++) {
            s32 x = i == 0 || i == 3 ? -HALF_WIDTH : HALF_WIDTH, y = i < 2 ? -HALF_HEIGHT : HALF_HEIGHT;
            s32 across = (x * turn_cos - y * turn_sin) >> 16, down = (x * turn_sin + y * turn_cos) >> 16;
            s32 depth = LETTERS.depth[n] + EYE + ((across * spin_sin) >> 16);

            across = LETTERS.x[n] + ((across * spin_cos) >> 16);
            corners[2 * i] = X + divided(across * SCALE, depth);
            corners[2 * i + 1] = Y + divided(down * SCALE, depth);
        }
        draw_flat_picture(((s32)PICTURES[n] & 0x7FFFF) >> 3, 0x4750, 0x418, corners);
    }
    return LETTERS.step == REST_AT;
}
