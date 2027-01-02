/* Ultimate: ours. The lines that only the arcade's coach has, for a disc built with the player's arcade ROM.
 * tools/arcade_voices.py makes ARC0.BIN to ARC2.BIN, a course's lines each, and has their format; docs/coach.md.
 *
 * arcade_lines_load  with the race: the lines go to main memory, as sound RAM has no room for them all
 * arcade_crew_chief  at a race's start, before its files are read: the crew chief speaks to the driver, once a race loaded, so not at
 *                    a restart. It is in the place of screen_off, which it calls
 * arcade_has         not 0 if the race has that line, by its number in the file
 * arcade_line        begins a line the race has
 * arcade_lines_step  each tick, in a pause too, as the sound goes on: unpacks the line that plays into sound RAM, ahead of the sound chip, and ends its song
 *
 * Song 25 plays the last ARCADE_ROOM bytes of tone bank 2, whatever is there (tools/coach_convert.py).
 *
 * tools/build_race.py compiles this into build/race/arcade_lines.s, which race.s includes. */

typedef signed char s8;
typedef unsigned char u8;
typedef signed short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;

#define FAR __attribute__((section(".bss.far")))

/* A line's blocks: a step's size and 16 words of three samples */
enum { BLOCK = 48, LINES = 32, COACH_CONTROL = 6, SONG = 25, ROLLING_START = 16, TOUGH_COURSE = 17 };
/* The sound chip plays 238 samples a tick. The first tick has to be ahead of it from the start, the others stay ahead */
enum { FIRST_BLOCKS = 15, BLOCKS = 7 };
/* Silence behind the line, until its song has ended */
enum { SILENT_BLOCKS = 42 };
/* ARCADE_ROOM, the sound RAM a line has (tools/coach_convert.py: ARCADE_SIZE) */
enum { ROOM_BLOCKS = 0x6900 / BLOCK };

typedef struct {
    s32 offset, samples;
} Entry;

extern u8 main_arcade_lines asm("main_arcade_lines");
extern s8 SHARED_COACH asm("SHARED_COACH"), COURSE asm("COURSE"), IS_ATTRACT asm("IS_ATTRACT"), IS_REPLAY asm("IS_REPLAY");
extern s8 SHARED_MODE asm("SHARED_MODE");               /* 0 a race of one player */
extern void main_load_file(const char *name, void *to) asm("main_load_file");
extern void main_play_sound(s32 control, s32 bank, s32 song) asm("main_play_sound");
extern void main_stop_song(s32 control) asm("main_stop_song");
extern void screen_off(void) asm("screen_off");
void arcade_lines_load(void) asm("arcade_lines_load");
void arcade_crew_chief(void) asm("arcade_crew_chief");
s32 arcade_has(s32 line) asm("arcade_has");
void arcade_line(s32 line) asm("arcade_line");
void arcade_lines_step(void) asm("arcade_lines_step");

/* An array, an even number of bytes, as tools/driving_test.py reads the constants */
static const char FILE_NAMES[3][10] = {"ARC0.BIN", "ARC1.BIN", "ARC2.BIN"};
/* Behind each course's ground, and behind the files that race_start reads to LOAD_PLACE after these (docs/ram_map.md) */
static Entry *const FILES[3] = {(Entry *)0x00279000, (Entry *)0x00279000, (Entry *)0x002C1000};
static u16 *const ARCADE_AT = (u16 *)0x25A6F196;        /* uncached */

static FAR struct {
    const u16 *from;
    u16 *to;
    s16 blocks;                 /* still to unpack; below 0 the silence behind them */
    s16 ticks;                  /* until the song ends, 0 when none plays */
    s16 last;                   /* the last sample, with 4 bits under it */
    s16 crew_chief;             /* 1 until he has spoken */
    const Entry *file;          /* 0 without the lines */
} line;

void arcade_lines_load(void)
{
    line.file = 0;
    line.ticks = 0;
    if (!main_arcade_lines || SHARED_COACH || (u8)COURSE > 2 || IS_ATTRACT || SHARED_MODE)
        return;
    main_load_file(FILE_NAMES[COURSE], FILES[COURSE]);
    line.file = FILES[COURSE];
    line.crew_chief = 1;
}

/* The next sample: the 5 bits at the top of a word's low half are its steps. A step's size has 5 bits under it, so that the
 * product has the sum in its high half: the SH-2 is slow at other shifts */
#define NEXT(bits) (p = (p * 14 >> 4) + (((s16)(bits) & ~0x7FF) * size >> 16), p >> 4)

static void unpack(s32 blocks)
{
    const u16 *from = line.from;
    u16 *to = line.to;
    s32 p = line.last, n, size, a, word;

    for (; blocks && line.blocks > -SILENT_BLOCKS && to != ARCADE_AT + ROOM_BLOCKS * (BLOCK / 2); blocks--) {
        if (line.blocks-- <= 0) {
            for (n = BLOCK / 2; n; n--)
                *to++ = 0;
            continue;
        }
        size = *from++;
        for (n = BLOCK / 6; n; n--) {
            word = *from++;
            a = NEXT(word << 1) << 8;
            *to++ = a | (NEXT(word << 6) & 0xFF);
            a = NEXT(word << 11) << 8;
            word = *from++;
            *to++ = a | (NEXT(word << 1) & 0xFF);
            a = NEXT(word << 6) << 8;
            *to++ = a | (NEXT(word << 11) & 0xFF);
        }
    }
    line.from = from;
    line.to = to;
    line.last = p;
}

s32 arcade_has(s32 number)
{
    return line.file && line.file[number].samples;
}

/* unpacked: the blocks to have ready at the start */
static void begin_arcade(s32 number, s32 unpacked)
{
    const Entry *entry = &line.file[number];

    line.from = (const u16 *)((const u8 *)line.file + entry->offset);
    line.to = ARCADE_AT;
    line.blocks = (u32)(entry->samples + BLOCK - 1) / BLOCK;
    line.ticks = (u32)entry->samples / 238 + 2;
    line.last = 0;
    unpack(unpacked);
    main_play_sound(0, 1, SONG);
}

void arcade_line(s32 number)
{
    begin_arcade(number, FIRST_BLOCKS);
}

/* All of the line at once, as no ticks come while the files are read */
void arcade_crew_chief(void)
{
    s32 number = COURSE ? TOUGH_COURSE : ROLLING_START;

    screen_off();
    if (arcade_has(number) && line.crew_chief && !IS_REPLAY)
        begin_arcade(number, ROOM_BLOCKS);
    line.crew_chief = 0;
}

void arcade_lines_step(void)
{
    if (!line.ticks)
        return;
    unpack(BLOCKS);
    if (!--line.ticks)
        main_stop_song(COACH_CONTROL);
}
