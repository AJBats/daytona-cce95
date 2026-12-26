/* The replay disc (make disc REPLAY=1, docs/replay.md): from boot straight into recorded races, each stage of them
 * timed on both CPUs, and the times on screen at the end. For a Saturn nobody holds: no pad, no menu, no cart, and no
 * save, which is neither read nor written.
 *
 * tools/replay_build.py makes this DAYTONA/REPLAY.BIN, for the room behind the main program that no program uses.
 * src/trace/trace.s, in the crash screen's place, loads it at boot and calls replay_init.
 *
 * - next_program is ours: it gives the race what the menu would have and lets the main program load it.
 * - After the kernel has read the controllers, the recorded buttons go into what it read. They go by the game's
 *   ticks since the race state became 1, not by the reads: a tick of three fields reads the pads twice.
 * - The stamps go into the low work RAM behind the ground. Nothing is worked out before the race is over. */

#include "race_places.h"
#include "main_places.h"
#include "replay_places.h"      /* the doors' memory, the races: tools/replay_build.py */

#define U8(a)  (*(volatile unsigned char *)(a))
#define U16(a) (*(volatile unsigned short *)(a))
#define U32(a) (*(volatile unsigned int *)(a))
#define THRU   0x20000000

#define RAW_REFRESH ((void (*)(void *, void *))MAIN_pad_port_get)
#define RAW_PADS    U32(MAIN_pad_port_data)
#define PROGRAM     U16(MAIN_program_number)
#define TICK        U32(MAIN_frame_count)
#define RACE_STATE  U8(RACE_VAR_RACE_STATE)
#define TRACE_ON    U32(TRACE_on | THRU)

#define GAS 0x01                /* bits of the buttons' high byte */

/* where the stamps go: behind the largest ground replayed, and behind the race's last file */
#define MASTER_STAMPS 0x00260000
#define MASTER_END    0x002B0000
#define SLAVE_STAMPS  0x002C1000
#define SLAVE_END     0x002DA000
#define DONE_TIMES    ((unsigned short *)0x002DA000)    /* a tick: when the master was done */

struct race {
    const unsigned char *buttons;       /* runs: how many ticks, the buttons */
    unsigned short ticks;
    unsigned char course;
    unsigned char before;               /* 1: the race program without the speedups */
};
#include "replay_races.h"

/* what the host may set in an emulator: 1 leaves the pad alone and notes its buttons at LOG */
unsigned int replay_record;
#define RECORD U32((unsigned int)&replay_record | THRU)
#define LOG ((volatile unsigned char *)(DONE_TIMES + 2048) + THRU)

enum { ROWS = 13, LATE = 14 };
struct result {
    unsigned int row[ROWS];             /* hundredths of a ms, but for the first two */
    unsigned int hash;
    unsigned short late[LATE];
};
static struct result results[RACES];

volatile unsigned char replay_race, replay_done;    /* races begun; 1 the race is over and its times are worked out */
static unsigned char racing;
static unsigned int first_tick, run_at, run_ends;
static const unsigned char *run;

/* ---- the pad ---- */

void replay_pads(void *a, void *b)
{
    volatile unsigned char *raw;
    const struct race *r = &races[replay_race - 1];
    unsigned int t;
    unsigned char held = GAS;

    RAW_REFRESH(a, b);
    raw = (volatile unsigned char *)RAW_PADS;
    if (PROGRAM != 4 || replay_done) {
        held = 0;
    } else {
        if (!racing && RACE_STATE == 1) {
            racing = 1;
            first_tick = TICK;
            run = r->buttons;
            run_ends = run[0];
            U32(TRACE_contexts | THRU) = MASTER_STAMPS;     /* the next stamp, and 8 on, where they end */
            U32((TRACE_contexts + 8) | THRU) = MASTER_END;
            U32((TRACE_contexts + TRACE_CONTEXT_SIZE) | THRU) = SLAVE_STAMPS;
            U32((TRACE_contexts + TRACE_CONTEXT_SIZE + 8) | THRU) = SLAVE_END;
            TRACE_ON = 1;
        }
        if (racing) {
            t = TICK - first_tick;
            if (t >= r->ticks)
                t = r->ticks - 1;
            if (RECORD) {
                LOG[t] = ~raw[2];
            } else {
                while (t >= run_ends) {
                    run += 2;
                    run_ends += run[0];
                }
                held = run[1];
            }
        }
        if (racing && RECORD)
            return;
    }
    raw[0] = 0x00;                      /* a digital pad, as SMPC reports it */
    raw[1] = 0x02;
    raw[2] = ~held;
    raw[3] = 0xFF;
}

/* ---- the times ---- */

/* counts of the timer (128 cycles at 28.636 MHz) to hundredths of a ms */
static unsigned int ms(unsigned int counts)
{
    return counts * 447 / 1000;
}

static unsigned int mean(unsigned int counts, unsigned int n)
{
    return counts / n * 447 / 1000 + counts % n * 447 / 1000 / n;
}

/* A CPU's stamps into the time each stage had to itself: sums[]. For the master, the ticks too, each from the end of one
 * wait_frame to the end of the next. */
static void add_up(const unsigned short *p, const unsigned short *end, unsigned int *sums, struct result *r)
{
    unsigned char open[24];
    unsigned int n = 0, last = 0, now = 0, start = 0, waited = 0, work, done = 0, d, i, fields = 0;
    unsigned int all_work = 0, most_work = 0, all_done = 0, ticks = 0, late = 0, all_waited = 0, most_done = 0, over;
    unsigned int synced = 0;

    for (; p < end; p += 2) {
        unsigned int stage = p[0] >> 1, stop = p[0] & 1;
        d = stage == S_timer_start && stop ? p[1] : (p[1] - last) & 0xFFFF;
        last = p[1];
        now += d;
        if (n) {
            sums[open[n - 1]] += d;
            if (open[n - 1] == S_wait_slave || open[n - 1] == S_run_on_slave)
                waited += d;
        }
        if (!stop) {
            if (n < sizeof open)
                open[n++] = stage;
            if (stage == S_vblank_in)
                fields++;
            if (stage == S_wait_frame)
                done = now - start;
            continue;
        }
        for (i = n; i && open[i - 1] != stage; i--)
            ;
        if (i)
            n = i - 1;
        if (stage != S_wait_frame || !r)
            continue;
        if (synced) {
            if (fields > 2) {
                if (late < LATE)
                    r->late[late] = ticks;
                late++;
            }
            work = done - waited;
            all_work += work;
            all_done += done;
            all_waited += waited;
            if (work > most_work)
                most_work = work;
            if (done > most_done)
                most_done = done;
            DONE_TIMES[ticks++] = done;
        }
        synced = 1;
        start = now;
        waited = fields = 0;
    }
    if (!r || !ticks)
        return;
    /* the time that one tick in a hundred is over */
    for (d = most_done; d; d -= d < 8 ? d : 8) {
        over = 0;
        for (i = 0; i < ticks; i++)
            over += DONE_TIMES[i] >= d;
        if (over * 100 >= ticks)
            break;
    }
    r->row[0] = ticks;
    r->row[1] = late;
    r->row[2] = mean(all_work, ticks);
    r->row[3] = ms(most_work);
    r->row[4] = mean(all_done, ticks);
    r->row[5] = ms(d);
    r->row[6] = ms(most_done);
    r->row[7] = mean(all_waited, ticks);
}

/* where every car is, and how it moves: the same in every run, or the race wasn't the same */
static unsigned int cars(void)
{
    unsigned int h = 0, i, k;
    const volatile unsigned int *p = (const volatile unsigned int *)(RACE_VAR_CARS | THRU);

    for (i = 0; i < 0x48 / 4; i++)
        h = (h << 5 | h >> 27) + p[i];
    p = (const volatile unsigned int *)((U32(RACE_VAR_AI_CARS_FIRST) & ~0xFF) | THRU);
    for (k = 0; k < 40; k++, p += 64)
        for (i = 0; i < 4; i++)
            h = (h << 5 | h >> 27) + p[i];
    return h;
}

/* the main loop's last call of a tick, after the game's own (step_files) */
void replay_tick(void)
{
    static unsigned int sums[2][STAGES];
    struct result *r;
    unsigned int i, n;

    ((void (*)(void))MAIN_step_files)();
    if (!racing || replay_done || TICK - first_tick < races[replay_race - 1].ticks)
        return;
    TRACE_ON = 0;
    replay_done = 1;
    ((void (*)(void))MAIN_wait_slave)();
    r = &results[replay_race - 1];
    r->hash = cars();
    for (i = 0; i < 2 * STAGES; i++)
        sums[0][i] = 0;
    add_up((unsigned short *)(MASTER_STAMPS | THRU), (unsigned short *)(U32(TRACE_contexts | THRU) | THRU), sums[0], r);
    add_up((unsigned short *)(SLAVE_STAMPS | THRU), (unsigned short *)(U32((TRACE_contexts + TRACE_CONTEXT_SIZE) | THRU) | THRU),
           sums[1], 0);
    n = r->row[0];
    r->row[8] = 0;
    for (i = FIRST_JOB; i < FIRST_IRQ; i++)
        r->row[8] += mean(sums[1][i], n);
    r->row[9] = mean(sums[0][S_player_car_tick], n);
    r->row[10] = mean(sums[0][S_course_list_course_draw], n);
    r->row[11] = mean(sums[1][S_draw_sectors_slave] + sums[1][S_draw_sector_list_slave], n);
    r->row[12] = mean(sums[1][S_ai_cars_slave], n);
    if (U32(TRACE_contexts | THRU) >= MASTER_END || U32((TRACE_contexts + TRACE_CONTEXT_SIZE) | THRU) >= SLAVE_END)
        r->row[0] = 9999;               /* the stamps ran out of room: these times are no good */
    /* the race is left by its own way out, as the attract is */
    U8(RACE_VAR_RACE_STATE) = 0;
    U8(RACE_VAR_ATTRACT_RESULT) = 3;
    U8(RACE_VAR_RACE_PHASE) = 6;
}

/* ---- the screen: src/crash.c's, with a page a screenful ---- */

#define VDP2(off) (*(volatile unsigned short *)(0x25F80000 + (off)))
#define BGON 0x20
#define VRAM ((volatile unsigned short *)0x25E00000)
#define PITCH 512

static const unsigned short setup[][2] = {
    {0x0E, 0x0300}, {0x10, 0x4444}, {0x12, 0xEEEE}, {0x14, 0x4444}, {0x16, 0xEEEE}, {0x18, 0xEEEE}, {0x1A, 0xEEEE},
    {0x1C, 0xEEEE}, {0x1E, 0xEEEE}, {0x20, 0x0001}, {0x28, 0x0032}, {0x78, 1}, {0x7C, 1}, {0xF8, 7},
};

#define FIRST '+'
static const unsigned short font['Z' + 1 - FIRST] = {
    ['+' - FIRST] = 0x05D0, ['-' - FIRST] = 0x01C0, ['.' - FIRST] = 0x0002, ['/' - FIRST] = 0x12A4,
    ['0' - FIRST] = 0x7B6F, 0x2C97, 0x73E7, 0x73CF, 0x5BC9, 0x79CF, 0x79EF, 0x7249, 0x7BEF, 0x7BCF,
    [':' - FIRST] = 0x0410,
    ['A' - FIRST] = 0x2BED, 0x6BAE, 0x3923, 0x6B6E, 0x79A7, 0x79A4, 0x396B, 0x5BED, 0x7497, 0x126A, 0x5BAD,
    0x4927, 0x5FED, 0x6B6D, 0x2B6A, 0x6BA4, 0x2B73, 0x6BAD, 0x388E, 0x7492, 0x5B6F, 0x5B6A, 0x5BFD, 0x5AAD,
    0x5A92, 0x72A7,
};

static volatile unsigned short *line, *pen;

static void ch(unsigned int c)
{
    unsigned int g = c - FIRST <= 'Z' - FIRST ? font[c - FIRST] : 0;
    volatile unsigned short *p = pen;
    int x, y;

    for (y = 0; y < 5; y++, p += 2 * PITCH - 6)
        for (x = 0; x < 3; x++, p += 2, g <<= 1)
            if (g & 0x4000)
                p[0] = p[1] = p[PITCH] = p[PITCH + 1] = 0xFFFF;
    pen += 8;
}

static void row(const char *s)          /* the next line, and its words */
{
    pen = line += 12 * PITCH;
    while (*s)
        ch(*s++);
}

static void number(unsigned int v, unsigned int base, unsigned int digits, unsigned int point, unsigned int right)
{
    volatile unsigned short *end;
    unsigned int i;

    end = pen = line + right * 8;
    for (i = 0; i < digits; i++) {
        if (point && i == point) {
            pen = end -= 8;
            ch('.');
        }
        pen = end -= 8;
        ch("0123456789ABCDEF"[v % base]);
        v /= base;
        if (!v && base == 10 && i >= point)
            break;
    }
}

static void page(const char *title)
{
    unsigned int i;

    for (i = 0; i < PITCH * 240 / 2; i++)
        ((volatile unsigned int *)VRAM)[i] = 0xA000A000;    /* dark blue */
    line = VRAM + 16;                                       /* 36 columns of 8 dots, rows of 12 */
    row(title);
    row("            THREE SEVEN   DINOSAUR");
    row("            BEFORE  NOW  BEFORE  NOW");
}

static const char *const names[ROWS] = {
    "TICKS", "LATE", "MAIN WORK", "MAIN MOST", "DONE AFTER", "1 IN 100", "DONE MOST", "WAITS", "2ND WORK", "MY CAR",
    "COURSE MAIN", "COURSE 2ND", "CARS 2ND",
};

static void wait_fields(unsigned int n)
{
    while (n--) {
        while (VDP2(4) & 8)
            ;
        while (!(VDP2(4) & 8))
            ;
    }
}

static void show(void)
{
    unsigned int i, k;

    __asm__ volatile ("ldc %0, sr" : : "r" (0xF0));         /* no interrupt of the game's touches the screen now */
    for (i = 0; i < 3; i++)
        U32(0x25FE0010 + i * 0x20) = 0;
    /* The mode is written once, at the width the clock is set for (the BIOS's note at 06000324): another width, even for
     * the moment a page takes to draw, and the picture rolls on a Saturn. BGON hides that moment. There is no waiting for
     * a VBlank before this: with the display off, its flag stays set on a Saturn. */
    VDP2(0) = 0x8000 | (U32(0x06000324) & 1);
    for (;;) {
        for (i = 0x0E; i < 0x120; i += 2)
            VDP2(i) = 0;
        for (i = 0; i < sizeof setup / sizeof setup[0]; i++)
            VDP2(setup[i][0]) = setup[i][1];
        VDP2(BGON) = 0;
        page("PAGE 1 OF 2: MS A TICK      " BUILD);
        for (k = 0; k < ROWS; k++) {
            row(names[k]);
            for (i = 0; i < RACES; i++)
                number(results[i].row[k], 10, 6, k < 2 ? 0 : 2, 18 + 6 * i);
        }
        row("CARS END AT");
        for (i = 0; i < RACES; i++)
            number(results[i].hash, 16, 5, 0, 18 + 6 * i);
        VDP2(BGON) = 1;
        wait_fields(900);
        VDP2(BGON) = 0;
        page("PAGE 2 OF 2: LATE TICKS     " BUILD);
        for (k = 0; k < LATE; k++) {
            row("");
            for (i = 0; i < RACES; i++)
                if (k < results[i].row[1])
                    number(results[i].late[k], 10, 6, 0, 18 + 6 * i);
        }
        VDP2(BGON) = 1;
        wait_fields(600);
    }
}

/* ---- from race to race ---- */

static void copy(void *to, const void *from, unsigned int n)
{
    unsigned char *t = to;
    const unsigned char *f = from;
    while (n--)
        *t++ = *f++;
}

int replay_next(int result)
{
    const struct race *r = &races[replay_race];
    const unsigned char *s = shared;
    unsigned int i;

    (void)result;
    if (replay_race == RACES)
        show();
    for (i = 0; i < sizeof shared_parts / sizeof shared_parts[0]; i++) {
        copy((void *)shared_parts[i].at, s, shared_parts[i].size);
        s += shared_parts[i].size;
    }
    U8(SHARED_COURSE) = r->course;
    /* SCREEN.BIN's block of the race before calls into that race's program. Until this race has loaded its own, there
     * is none, as before the first race: the race program looks at this byte. */
    U8(MAIN_race_block) = 0;
    /* the race program with or without the speedups, and the doors' way on into it */
    copy((void *)MAIN_race_bin_name, r->before ? "RACB.BIN" : "RACE.BIN", 8);
    copy((void *)(TRACE_targets | THRU), r->before ? targets_before : targets_now, sizeof targets_now);
    replay_race++;
    replay_done = racing = 0;
    PROGRAM = 3;                        /* as if the menu had ended with a race to start */
    return ((int (*)(int))MAIN_next_program)(1);
}

void replay_init(void)
{
    unsigned int i;

    for (i = 0; i < sizeof hooks / sizeof hooks[0]; i++)
        U32(hooks[i].at) = (unsigned int)hooks[i].to;
}

__attribute__((section(".text.entry"), used))
static const unsigned int header[2] = { 0x52504C59, (unsigned int)replay_init };
