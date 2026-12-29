/* Ultimate, game_over_letters: ours, in place of CCE's swinging letters.
 * The eight letters of GAME OVER dance as 95's do, to 95's jingle, "G,A,M,E,O,V,E,R" (CD track 20 here). 95 has two dances.
 * When time runs out each letter comes flying to its place, turns, and they all spin twice. When the race is done they come from
 * the other side, mirrored, cross over, and change places as they spin. The corners are 95's own (tools/game_over_letters.py).
 *
 * results_sounds            before the results show: brings the announcer's words for this place, and sends the drive to the
 *                           jingle, to wait there while they are spoken
 * game_over_letters_start   before the jingle is asked for
 * game_over_letters_step    each tick: moves the letters to where the CD is in the jingle, and draws them
 * game_over_letters_finish  puts them all at rest, for the fade
 *
 * In 95 each letter lands on a beat of the jingle, as it is said. The drive takes a while to start the track, and not always
 * the same, so the CD's own place in it is the clock, from where the disc's table of contents says the track starts. With no
 * music to follow (the CD's music off, or a drive that doesn't answer) the letters start by themselves.
 *
 * tools/build_race.py compiles this into build/race/game_over_letters.s, which race.s includes. */

typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef int s32;

#include "game_over_letters_data.h"

#define JINGLE 20
#define SECTORS_A_SECOND 75
/* The dance's tick 0, in half sectors from the track's start: from here the first letter, 3 ticks on, is seen to land on the second
 * beat, 0.5 s in, and each of the others on the next one, as in 95. A picture shows 4 frames after its tick */
#define DANCE_AT 37
#define TICK_AT(clock) (((clock) - DANCE_AT) * 20 / (SECTORS_A_SECOND * 2))
/* Ticks of the race program, 30 a second. The jingle is asked for so that it sounds 3.3 s after the announcer's "You placed"
 * began, as in 95: they have said the place by then */
#define JINGLE_AT 96
/* From there, before the letters start without music */
#define NO_MUSIC 60

#define CD_PLAYS 3

/* The middle of the row */
#define X 160
#define Y 149

typedef struct {
    u8 state;                   /* the drive's, low 4 bits */
    u8 pad1[3];
    u8 flags, control, track, index;
    s32 sector;                 /* on the disc */
} CdStatus;

typedef struct {
    s32 kind;                   /* 2: a track and an index */
    u8 track, index, pad[6];
} CdPlace;

extern struct {
    s32 track_start;            /* the disc's sector */
    s16 waited;                 /* ticks since the jingle was asked for */
    s16 clock;                  /* half sectors since the track's start, -1 before */
    s8 finished;
    u8 jingle_in;               /* ticks until the jingle is asked for, 0: it has been */
    u8 done;                    /* the race is, time didn't run out */
} LETTERS asm("LETTER_DANCE");
extern s32 laps_done(void) asm("laps_done");
extern u8 RACE_PLACE asm("RACE_PLACE");
extern char SOUND_NAME[9] asm("main_goal_snd_name");
extern s32 TOC[102] asm("SCREEN_FILE");         /* RESULT.BIN has been handed out by then */
extern void main_load_sounds(s32 set) asm("main_load_sounds");
extern s32 main_cd_seek(const CdPlace *) asm("main_cd_seek");
extern s32 main_cd_get_toc(s32 *) asm("main_cd_get_toc");
extern void main_play_cd_once(s32 track) asm("main_play_cd_once");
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
    jingle.track = JINGLE;
    jingle.index = 1;
    main_cd_seek(&jingle);
    LETTERS.jingle_in = JINGLE_AT;
}

/* The linked race asks for the jingle itself, right after this */
void game_over_letters_start(void) {
    LETTERS.track_start = 0;
    if (main_cd_get_toc(TOC) == 0)
        LETTERS.track_start = TOC[JINGLE - 1] & 0xFFFFFF;
    LETTERS.waited = 0;
    LETTERS.clock = -1;
    LETTERS.finished = 0;
    LETTERS.done = laps_done();
}

void game_over_letters_finish(void) {
    LETTERS.finished = 1;
    LETTERS.jingle_in = 0;
}

/* The dance's tick, 20 a second as in 95; negative before it */
static s32 dance_tick(void) {
    CdStatus cd;

    if (LETTERS.finished)
        return ROUND_REST_AT;
    if (LETTERS.jingle_in) {
        if (--LETTERS.jingle_in == 0)
            main_play_cd_once(JINGLE);
        return -1;
    }
    if (main_cd_get_status(&cd) == 0 && (cd.state & 15) == CD_PLAYS && cd.track == JINGLE && cd.index == 1) {
        if (!LETTERS.track_start)
            LETTERS.track_start = cd.sector;
        LETTERS.clock = (cd.sector - LETTERS.track_start) * 2;
        return TICK_AT(LETTERS.clock);
    }
    if (LETTERS.clock >= 0)
        LETTERS.clock += SECTORS_A_SECOND * 2 / 30;
    else if (++LETTERS.waited > NO_MUSIC)
        LETTERS.clock = DANCE_AT;
    else
        return -1;
    return TICK_AT(LETTERS.clock);
}

/* A letter that comes: how large it is after so many ticks, the right way round or mirrored */
static const s8 *coming(s8 *box, s32 in, s32 mirrored) {
    const s8 *edge = IN[in < IN_STEPS ? in : IN_STEPS];

    box[0] = box[6] = edge[mirrored ? 2 : 0];
    box[1] = box[3] = edge[1];
    box[2] = box[4] = edge[mirrored ? 0 : 2];
    box[5] = box[7] = edge[3];
    return box;
}

/* r0 = 1 when they have come to rest */
s32 game_over_letters_step(void) {
    s32 tick = dance_tick();
    s32 rest = LETTERS.done ? ROUND_REST_AT : REST_AT;
    s32 n, i;

    if (tick < 0)
        return 0;
    if (tick > rest)
        tick = rest;
    for (n = 7; n >= 0; n--) {
        s32 in = tick - 10 * n, turned = tick - TURN_AT - TURN_EACH * n;
        s32 x;
        const s8 *shape;
        s8 box[8];
        s16 corners[8];

        if (in <= 0)
            continue;
        if (LETTERS.done) {
            if (tick >= ROUND_AT) {
                const s8 *round = ROUND[ROUND_TICKS[tick - ROUND_AT]];

                x = HOME[n] + round[1 + n];
                shape = ROUND_SHAPES[ROUND_SETS[round[0]][n]];
            } else if (turned >= 0) {
                x = CROSS[n][turned < CROSS_STEPS ? turned : CROSS_STEPS - 1];
                shape = ROUND_SHAPES[0];
            } else {
                x = in < FLY_STEPS ? FLY_ACROSS[n][in] : ARRIVE[n];
                shape = coming(box, in, 1);
            }
        } else {
            x = MIDDLE[n];
            if (tick >= SPIN_AT + SPIN_FIRST_STEPS)
                shape = SPIN[SPIN_TICKS[tick - SPIN_AT - SPIN_FIRST_STEPS]];
            else if (tick >= SPIN_AT)
                shape = SPIN_FIRST[tick - SPIN_AT][n];
            else if (turned >= 0)
                shape = TURN[n][turned < TURN_STEPS ? turned : TURN_STEPS - 1];
            else {
                if (in < FLY_STEPS)
                    x = FLY[n][in];
                shape = coming(box, in, 0);
            }
        }
        for (i = 0; i < 8; i += 2) {
            corners[i] = X + x + shape[i];
            corners[i + 1] = Y + shape[i + 1];
        }
        draw_flat_picture(((s32)PICTURES[n] & 0x7FFFF) >> 3, 0x4750, 0x418, corners);
    }
    return tick == rest;
}
