/* The driving bot (make disc BOT=1, docs/bot.md): plays CCE from the pad on a Saturn nobody holds,
 * running from the 4 MB extended RAM cart (src/bot/loader.c loads it there at boot). bot_init
 * repoints the kernel's pad read (its call of 060063FC through the literal at 0600573C) to bot_tick,
 * which lets the pad be read, then writes player 1's buttons over it: the script's step decides them,
 * by what the game shows, and in a race the driver (drive.c) does. Every frame of a race, and every
 * 30th otherwise, a record goes into the telemetry ring at TLM_AT. */
#include "bot.h"

/* the script: what to play, in order */
enum { S_RACE, S_WAIT, S_MODE, S_STOP };
struct step {
    unsigned char op, arg;
    unsigned short frames;
};

static const struct step script[] = {
    { S_RACE, 0, 0 },                   /* Three Seven */
    { S_STOP, 0, 0 },
};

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

static unsigned short held, last, hold, gap, t;
static unsigned char program, step, raced;
static unsigned int frame, rtick, gtick, waited;
static unsigned char started;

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

/* the menus to an Arcade race on the course */
static void to_race(int course)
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

void bot_tick(void)
{
    const volatile struct replay *replay = (const volatile struct replay *)REPLAY_AT;
    const struct step *s = &script[step];
    struct tlm_rec r = { 0 };
    unsigned char p;
    unsigned short b;

    PAD_READ();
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
        if (replay->magic == REPLAY_MAGIC && p == 4 && GAME_TYPE == 0) {
            raced = 1;
            held = !started ? B_GAS : gtick + 1 < replay->count ? replay->buttons[gtick + 1] : 0;
            hold = gap = 0;
        } else if (replay->magic == REPLAY_MAGIC && p == 3 && waited < replay->pre_wait) {
            waited++;
            held = 0;
        } else if (p == 4 && GAME_TYPE == 0 && RACE_STATE <= 1) {
            if (!raced)
                drive_reset();
            raced = 1;
            b = drive(s->arg, &r);
            held = started ? b : B_GAS;     /* the rolling start: the gas alone */
            hold = gap = 0;
        } else if (p == 4) {
            held = 0;                   /* the goal, results and ending play out */
        } else {
            to_race(s->arg);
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

    PAD[0] = held;
    PAD[1] = held & ~last;
    PAD[2] = held & ~last;
    PAD[3] = held;
    last = held;
    if (p == 4 || r.note || frame % 30 == 0)
        log_rec(&r);
}

void bot_init(void)
{
    volatile struct tlm_head *h = (volatile struct tlm_head *)TLM_AT;

    h->magic = TLM_MAGIC;
    h->count = 0;
    h->size = sizeof(struct tlm_rec);
    h->cap = (0x00100000 - sizeof(struct tlm_head)) / sizeof(struct tlm_rec);
    U32(PAD_CALL_LIT) = (unsigned int)bot_tick;
}

/* the header src/bot/loader.c reads */
__attribute__((section(".text.entry"), used))
static const unsigned int header[2] = { 0x424F5431, (unsigned int)bot_init };
