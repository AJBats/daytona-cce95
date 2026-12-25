/* The self-playing test disc (make disc AUTOTEST=1, GitHub #13): stands in
 * for player 1's pad on a Saturn nobody is holding, and plays the path that
 * left the credits' jingle looping for a player. Built by tools/crash.py in
 * the crash screen's place (DAYTONA/CRASH.BIN, loaded at boot by
 * src/main/main/init_and_load_crash_screen.s), so the test disc has no crash screen.
 *
 * The path: Arcade, Desert City, the first car in AT; the race is won about
 * ten seconds after it starts, the game's own way (the player's laps past
 * the race's, read by the goal check 0602C3BE; patches/probe/place_first.s
 * holds the place at 1st, and the times are set to 4'00"00 so there's no
 * record to enter); patches/probe/staff_roll.s sends the win to CCE's staff
 * roll; NO at REPLAY?; then GAME MODE : GRANDPRIX, as the player did, and
 * Desert City again, left to run.
 *
 * Every frame, from the VBlank-IN handler's pad read (its call of 060063FC,
 * through the literal at 0600573C, which autotest_init repoints), the
 * script presses buttons by what the game shows: the program (06019A21:
 * 2 attract and title, 3 menus, 4 race, 5 records, 7 staff roll), the menu's
 * title state and screen, the race's state and the replay prompt's cursor.
 * Player 1's record at 060072C4 (held, pressed, repeat, held last frame)
 * gets the script's buttons in place of the pad's. */

#include "race_places.h"      /* the race's variables, from tools/race_syms.py */
#include "main_places.h"      /* and in the main program, from tools/main_syms.py */
#include "menu_places.h"      /* where things are in the menu, from tools/menu_syms.py */
#include "name_places.h"      /* and in the name entry, from tools/prog_syms.py */

#define U8(a)  (*(volatile unsigned char *)(a))
#define U16(a) (*(volatile unsigned short *)(a))
#define U32(a) (*(volatile unsigned int *)(a))

#define PAD_READ     ((void (*)(void))MAIN_read_pads)
#define PAD_CALL_LIT MAIN_vblank_read_pads
#define PAD          ((volatile unsigned short *)MAIN_pads)

#define PROGRAM      U8((MAIN_program_number + 1))
#define TITLE_STATE  U8(MENU_title_state)     /* the menu's title: 7 once the main menu is up */
#define SCREEN       U8(MENU_select_state)     /* the menu's screen: 0 main, 17 course, 19 car */
#define COURSE       U8(SHARED_COURSE)     /* follows the course cursor */
#define GAME_TYPE    U8(SHARED_MODE)     /* 0 Arcade */
#define GAME_MODE    U8(SHARED_ARCADE_TYPE)     /* 0 NORMAL, 1 GRANDPRIX, 2 ENDURANCE */
#define RACE_STATE   U8(RACE_VAR_RACE_STATE)     /* 1 racing */
#define PLAYER_REC   U32(RACE_VAR_PLAYER_RECORD)
#define RACE_LAPS    U16(RACE_VAR_RACE_LAPS)
#define PROMPT_YES   U8(NAME_replay_chosen)     /* REPLAY?: 1 YES, 0 NO */

#define B_B     0x0100
#define B_C     0x0200
#define B_A     0x0400
#define B_START 0x0800
#define B_UP    0x1000
#define B_DOWN  0x2000
#define B_LEFT  0x4000
#define B_RIGHT 0x8000

#define DESERT_CITY 4
#define HOLD 6                          /* frames a button is held */
#define GAP 40                          /* frames between presses */
#define WIN_AFTER 600                   /* frames of racing before the win */

static unsigned short held, last, hold, gap, t, racing;
static unsigned char program, won;

static void press(unsigned short b)
{
    if (!hold && !gap) {
        held = b;
        hold = HOLD;
    }
}

static void win(void)
{
    volatile unsigned char *rec = (volatile unsigned char *)PLAYER_REC;
    *(volatile unsigned short *)(rec + 0x12) = 24000;
    *(volatile unsigned short *)(rec + 0x16) = 24000;
    *(volatile unsigned short *)(rec + 0x1E) = 24000;
    *(volatile unsigned short *)(rec + 8) = RACE_LAPS + 1;
    won = 1;
}

void autotest_tick(void)
{
    unsigned char p;

    PAD_READ();
    p = PROGRAM;
    if (p != program) {
        program = p;
        t = racing = 0;
    } else if (t != 0xFFFF) {
        t++;
    }
    if (hold) {
        if (!--hold) {
            held = 0;
            gap = GAP;
        }
    } else if (gap) {
        gap--;
    }

    switch (p) {
    case 2:
        if (t > 60)
            press(B_START);
        break;
    case 3:
        if (won)
            GAME_MODE = 1;
        if (t < 60)
            break;
        if (TITLE_STATE != 7)
            press(B_START);
        else if (SCREEN == 17 && COURSE != DESERT_CITY)
            press(B_DOWN);
        else
            press(B_C);
        break;
    case 4:
        if (RACE_STATE == 1 && racing != 0xFFFF)
            racing++;
        if (!won && GAME_TYPE == 0 && racing > WIN_AFTER)
            win();
        break;
    case 5:
        if (t < 120)
            break;
        press(PROMPT_YES == 1 ? B_RIGHT : B_A);
        break;
    }

    PAD[0] = held;
    PAD[1] = held & ~last;
    PAD[2] = held & ~last;
    PAD[3] = held;
    last = held;
}

void autotest_init(void)
{
    U32(PAD_CALL_LIT) = (unsigned int)autotest_tick;
}

/* The header src/main/main/init_and_load_crash_screen.s reads: the magic word, then the init it calls. */
__attribute__((section(".text.entry"), used))
static const unsigned int header[2] = { 0x43525348, (unsigned int)autotest_init };
