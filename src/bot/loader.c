/* The driving bot's loader (make disc BOT=1, docs/bot.md): built by tools/crash.py in the crash
 * screen's place (DAYTONA/CRASH.BIN, loaded at boot by src/main/main/init_and_load_crash_screen.s, which calls loader_init).
 * With the 4 MB extended RAM cart in the slot (its ID, the byte at 04FFFFFF, reads 0x5C), it loads
 * DAYTONA/BOT.BIN into the cart at 02400000 through the kernel's file load (060058B4, as
 * src/main/main/init_and_load_crash_screen.s uses it) and calls the bot's init from its header. Without the cart the game runs
 * as it is. The load writes through the cache-through address, so no cache line holds old bytes of
 * the bot. */

#define CART_ID   (*(volatile unsigned char *)0x24FFFFFF)
#define CART_4MB  0x5C
#define BOT_LOAD  ((void *)0x22400000)
#include "main_places.h"

#define FILE_LOAD ((void (*)(const char *, void *))MAIN_load_file)
#define BOT_MAGIC 0x424F5431            /* 'BOT1' */

struct bot_header {
    unsigned int magic;
    void (*init)(void);
};

static const char name[] = "BOT.BIN";

void loader_init(void)
{
    const struct bot_header *h = (const struct bot_header *)BOT_LOAD;

    if (CART_ID != CART_4MB)
        return;
    FILE_LOAD(name, BOT_LOAD);
    if (h->magic == BOT_MAGIC)
        ((void (*)(void))((unsigned int)h->init))();
}

/* The header src/main/main/init_and_load_crash_screen.s reads: the magic word, then the init it calls. */
__attribute__((section(".text.entry"), used))
static const unsigned int header[2] = { 0x43525348, (unsigned int)loader_init };
