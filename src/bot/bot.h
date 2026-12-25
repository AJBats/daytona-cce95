/* The driving bot (docs/bot.md): what it reads of the game, and what its parts share. */
#ifndef BOT_H
#define BOT_H

#define U8(a)  (*(volatile unsigned char *)(a))
#define S8(a)  (*(volatile signed char *)(a))
#define U16(a) (*(volatile unsigned short *)(a))
#define S16(a) (*(volatile short *)(a))
#define U32(a) (*(volatile unsigned int *)(a))
#define S32(a) (*(volatile int *)(a))

/* the pad: once a frame the kernel refreshes the raw controller data from SMPC (0600BBC4, called
   through the literal at 06006528, with the pointer at RAW_PADS: 8 bytes a port) and turns it into
   each player's record (player 1's at 060072C4: held, pressed, repeat, held last frame) */
#include "race_places.h"
#include "main_places.h"
#include "menu_places.h"
#include "name_places.h"

#define RAW_REFRESH  ((void (*)(void *, void *))MAIN_pad_port_get)
#define RAW_CALL_LIT MAIN_read_pads_get
#define RAW_PADS     MAIN_pad_port_data
#define PAD          ((volatile unsigned short *)MAIN_pads)

/* where the game is */
#define PROGRAM      U8((MAIN_program_number + 1))     /* 1 logos, 2 attract and title, 3 menus, 4 race, 5 records,
                                           7 staff roll */
#define TITLE_STATE  U8(MENU_title_state)     /* the menu's title: 7 once the main menu is up */
#define SCREEN       U8(MENU_select_state)     /* the menu's screen: 0 main, 17 course, 19 car */
#define MENU_CURSOR  U8(MENU_mode_cursor)     /* the main menu's: 10 ARCADE, 11 TIME ATTACK, 12 2PLAYER... */
#define COURSE       U8(SHARED_COURSE)     /* follows the course cursor; the race's course */
#define GAME_TYPE    U8(SHARED_MODE)     /* 0 Arcade */
#define GAME_MODE    U8(SHARED_ARCADE_TYPE)     /* 0 NORMAL, 1 GRANDPRIX, 2 ENDURANCE */
#define RACE_STATE   U8(RACE_VAR_RACE_STATE)     /* 0 rolling start, 1 racing, 3 goal, 6 results, 8 ending */
#define PLACE        U8(RACE_VAR_RACE_PLACE)     /* 1-based */
#define PLAYER_REC   U32(RACE_VAR_PLAYER_RECORD)    /* laps: the word at +8 */
#define RACE_LAPS    U16(RACE_VAR_RACE_LAPS)
#define PROMPT_YES   U8(NAME_replay_chosen)     /* REPLAY?: 1 YES, 0 NO */
#define TRACK_ASKED  U8(MAIN_cd_track)     /* the CD track the music last asked for */
#define TRACK_LOOPED U8(MAIN_cd_track_repeat)

/* the player's car: x, z (16.16) at +0, +8, yaw at +0xE (65536 a turn, the heading is -yaw),
   km/h at +0x34 */
#define CAR          RACE_VAR_CARS
#define CAR_X        S32(CAR + 0x00)
#define CAR_Z        S32(CAR + 0x08)
#define CAR_YAW      U16(CAR + 0x0E)
#define CAR_KMH      S32(CAR + 0x34)

/* pad buttons, as the record holds them (TYPE A: B gas, C brake) */
#define B_B     0x0100
#define B_C     0x0200
#define B_A     0x0400
#define B_START 0x0800
#define B_UP    0x1000
#define B_DOWN  0x2000
#define B_LEFT  0x4000
#define B_RIGHT 0x8000
#define B_GAS   B_B
#define B_BRAKE B_C

/* a racing line: a point a tick of a CPU car's lap (tools/bot_lines.py) */
struct line {
    const int *x, *z;
    const short *kmh;
    int n;
    int top;                            /* the CPU car's cruising speed: its 90th percentile */
};
extern const struct line lines[5];
extern const unsigned short atan_table[65];   /* atan(i / 64) in 65536ths of a turn */

/* telemetry: a ring in the cart that tools/bot_run.py reads */
#define TLM_AT    0x02700000
#define TLM_MAGIC 0x544C4D31            /* 'TLM1' */
struct tlm_head {
    unsigned int magic, count, cap, size;
};
struct tlm_rec {
    unsigned int frame;
    unsigned char program, race, place, lap;
    int x, z;
    unsigned short kmh, idx;
    unsigned short buttons;
    short err;
    unsigned char track, looped, step, note;
    unsigned short target;
    short lat;                          /* 16ths of a unit right of the line */
    unsigned int drones;                /* a checksum of the CPU cars' positions */
    unsigned int rtick;                 /* ticks since the race program started */
    unsigned short yaw, spare;
    unsigned int gtick;                 /* 1 + ticks since racing began (the race state's first 1), 0 before */
};

/* a replay (tools/bot_run.py --replay pokes it in before the race): the buttons for each tick from
   the moment racing begins, played instead of the driver; pre_wait ticks of standing still on the
   menus first move the race's start against the console's clocks. Before racing begins the gas is
   held throughout, or with launch set, while the car stands only once the standing start's
   COUNTDOWN is down to launch ticks: full revs at GO spin the wheels (tools/race_ml.py --launch) */
#define REPLAY_AT    0x02600000
#define REPLAY_MAGIC 0x52504C31         /* 'RPL1' */
struct replay {
    unsigned int magic, count, pre_wait, launch;
    unsigned short buttons[1];
};
#define COUNTDOWN    U16(RACE_VAR_START_COUNTDOWN)    /* the standing start: ticks to GO */

/* the driver's settings for each stretch of a course (tools/bot_opt.py writes them into the cart):
   for each of SECTIONS stretches of the line, a speed to aim for in km/h (0: the driver's own
   choice), the point steered at moved across the line (4ths of a unit, + right), and the point
   steered at further on or nearer (points of the line) */
#define SECTIONS       64
#define SETTINGS_AT    0x02620000
#define SETTINGS_MAGIC 0x53455431       /* 'SET1' */
struct stretch {
    short kmh;
    signed char across, ahead;
};
struct settings {
    unsigned int magic;
    unsigned char course, spare[3];
    struct stretch at[SECTIONS];
};

/* drive.c */
void drive_reset(void);
unsigned short drive(int course, struct tlm_rec *r);

#endif
