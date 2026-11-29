/* The driving bot (make disc BOT=1, docs/bot.md): plays CCE from the pad on a Saturn nobody holds,
 * running from the 4 MB extended RAM cart (src/bot/loader.c loads it there at boot). bot_init
 * repoints the kernel's raw controller refresh (its call of 0600BBC4 through the literal at 06006528)
 * to bot_raw, which lets it refresh, then writes player 1's buttons into the raw data: the script's
 * step decides them, by what the game shows, and in a race the driver (drive.c) does. Every frame of a race, and every
 * 30th otherwise, a record goes into the telemetry ring at TLM_AT. */
#include "bot.h"

/* the script: what to play, in order. A race step's arg is the course (0 Three Seven, 1 Dinosaur
   Canyon, 2 Sea-Side, 3 National Park, 4 Desert City), its type the game type (0 Arcade, 1 Time
   Attack, as 002FC233) */
enum { S_RACE, S_WAIT, S_MODE, S_STOP };
struct step {
    unsigned char op, arg, type;
    unsigned short frames;
};

static const struct step built_in[] = {
    { S_RACE, 0, 1, 0 },                /* Three Seven, Time Attack */
    { S_STOP, 0, 0, 0 },
};

/* a script pushed into the cart before boot (tools/bot_run.py --script) takes the built-in one's
   place: SCRIPT_MAGIC, then the steps as struct step lays them out */
#define SCRIPT_AT    0x02610000
#define SCRIPT_MAGIC 0x53435231         /* 'SCR1' */
static const struct step *script = built_in;

#define HOLD 6                          /* frames a button is held */
#define GAP  40                         /* frames between presses */

/* gcc's own calls for struct copies and clears; there's no C library here */
void *memset(void *d, int c, unsigned int n)
{
    unsigned char *p = d;
    while (n--)
        *p++ = (unsigned char)c;
    return d;
}

void *memcpy(void *d, const void *s, unsigned int n)
{
    unsigned char *p = d;
    const unsigned char *q = s;
    while (n--)
        *p++ = *q++;
    return d;
}

static unsigned short held, hold, gap, t;
static unsigned char program, step, raced;
static unsigned int frame, rtick, gtick, waited;
static unsigned char started;

/* player 1's buttons go into the kernel's raw controller data (port 1's record at the pointer in
   060131D0: device 0x00, 2 bytes, then the buttons active-low, as SMPC reports a digital pad), right
   after the kernel refreshes it from SMPC (its call of 0600BBC4, through the literal at 06006528)
   and before it turns them into the pad record at 060072C4 (held, pressed, repeat, held last frame).
   So the game gets them as it gets a real pad's, at the same moment: a record written over afterwards
   didn't reach the start of a standing start. */
static void write_raw(void)
{
    volatile unsigned char *raw = (volatile unsigned char *)U32(RAW_PADS);

    raw[0] = 0x00;
    raw[1] = 0x02;
    raw[2] = (unsigned char)~(held >> 8);
    raw[3] = (unsigned char)~held | 0x07;
}

static void press(unsigned short b)
{
    if (!hold && !gap) {
        held = b;
        hold = HOLD;
    }
}

static void log_rec(struct tlm_rec *r)
{
    volatile struct tlm_head *h = (volatile struct tlm_head *)TLM_AT;
    struct tlm_rec *ring = (struct tlm_rec *)(TLM_AT + sizeof(struct tlm_head));
    void *p;

    r->frame = frame;
    r->program = PROGRAM;
    r->race = RACE_STATE;
    r->place = PLACE;
    r->lap = PLAYER_REC ? U16(PLAYER_REC + 8) : 0;
    r->x = CAR_X;
    r->z = CAR_Z;
    r->kmh = CAR_KMH;
    r->buttons = held;
    r->track = TRACK_ASKED;
    r->looped = TRACK_LOOPED;
    r->step = step;
    r->rtick = rtick;
    r->gtick = started ? gtick + 1 : 0;   /* 0 before racing begins */
    r->yaw = CAR_YAW;
    {
        unsigned int sum = 0;
        int k;
        for (k = 10; k < 30; k++)
            sum = (sum << 1 | sum >> 31) ^ U32(0x060FC000 + k * 0x200) ^ U32(0x060FC008 + k * 0x200);
        r->drones = sum;
    }
    p = &ring[h->count % h->cap];
    *(struct tlm_rec *)p = *r;
    h->count = h->count + 1;
}

/* the menus to a race of the type on the course: the main menu's cursor (MENU_CURSOR, 10 + the
   game type for ARCADE and TIME ATTACK) to the type, the course cursor to the course, then C through
   the car, the gearbox (the automatic) and Time Attack's SELECT LAPS (8 laps) */
static void to_race(int course, int type)
{
    switch (program) {
    case 2:
        if (t > 60)
            press(B_START);
        break;
    case 3:
        if (t < 60)
            break;
        if (TITLE_STATE != 7)
            press(B_START);
        else if (SCREEN == 0 && MENU_CURSOR != 10 + type)
            press(MENU_CURSOR < 10 + type ? B_DOWN : B_UP);
        else if (SCREEN == 17 && COURSE != course)
            press(COURSE < course ? B_DOWN : B_UP);
        else
            press(B_C);
        break;
    case 5:                             /* records: NO at REPLAY?, else on */
        if (t < 120)
            break;
        press(PROMPT_YES == 1 ? B_RIGHT : B_A);
        break;
    }
}

static void tick(void)
{
    const volatile struct replay *replay = (const volatile struct replay *)REPLAY_AT;
    const struct step *s = &script[step];
    struct tlm_rec r = { 0 };
    unsigned char p;

    frame++;
    p = PROGRAM;
    if (p != program) {
        if (program == 4 && raced)
            step++, s = &script[step], raced = 0;
        program = p;
        t = 0;
        rtick = gtick = 0;
        started = 0;
        r.note = 1;
    } else {
        if (t != 0xFFFF)
            t++;
        rtick++;
        gtick++;
    }
    if (p == 4 && !started && RACE_STATE == 1)
        started = 1, gtick = 0;
    if (hold) {
        if (!--hold) {
            held = 0;
            gap = GAP;
        }
    } else if (gap) {
        gap--;
    }

    switch (s->op) {
    case S_RACE:
        if (replay->magic == REPLAY_MAGIC && p == 4 && GAME_TYPE == s->type) {
            raced = 1;
            if (!started)
                held = !replay->launch || CAR_KMH || COUNTDOWN <= replay->launch ? B_GAS : 0;
            else
                held = gtick + 1 < replay->count ? replay->buttons[gtick + 1] : 0;
            hold = gap = 0;
        } else if (replay->magic == REPLAY_MAGIC && p == 3 && waited < replay->pre_wait) {
            waited++;
            held = 0;
        } else if (p == 4 && GAME_TYPE == s->type && RACE_STATE <= 1) {
            if (!raced)
                drive_reset();
            raced = 1;
            /* before racing begins, the gas alone, and nothing else to work out: the race is being
               set up and the car placed */
            held = started ? drive(s->arg, &r) : B_GAS;
            hold = gap = 0;
        } else if (p == 4) {
            held = 0;                   /* the goal, results and ending play out */
        } else {
            to_race(s->arg, s->type);
        }
        break;
    case S_WAIT:
        held = 0;
        if (t >= s->frames)
            step++;
        break;
    case S_MODE:
        GAME_MODE = s->arg;
        step++;
        break;
    case S_STOP:
        held = 0;
        break;
    }

    if (p == 4 || r.note || frame % 30 == 0)
        log_rec(&r);
}

/* the kernel's raw controller refresh, called as it calls 0600BBC4 */
void bot_raw(void *a, void *b)
{
    RAW_REFRESH(a, b);
    tick();
    write_raw();
}

void bot_init(void)
{
    volatile struct tlm_head *h = (volatile struct tlm_head *)TLM_AT;

    if (U32(SCRIPT_AT) == SCRIPT_MAGIC)
        script = (const struct step *)(SCRIPT_AT + 4);

    h->magic = TLM_MAGIC;
    h->count = 0;
    h->size = sizeof(struct tlm_rec);
    h->cap = (0x00100000 - sizeof(struct tlm_head)) / sizeof(struct tlm_rec);
    U32(RAW_CALL_LIT) = (unsigned int)bot_raw;
}

/* the header src/bot/loader.c reads */
__attribute__((section(".text.entry"), used))
static const unsigned int header[2] = { 0x424F5431, (unsigned int)bot_init };
