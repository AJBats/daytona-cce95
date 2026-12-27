/* The race program: at the address the main program loads it. */
OUTPUT_FORMAT("elf32-sh")
OUTPUT_ARCH(sh)

SECTIONS
{
    . = 0x06028000;

    .text : {
        *(.text*)
    }

    /* Constants of C code, when there is some. */
    .rodata : {
        *(.rodata*)
    }

    /* The tables, right behind the code, on the cache's lines as CCE's stood (0604E138) */
    . = ALIGN(. + 8, 16) - 8;
    .tables : {
        *(.tables)
    }
    program_end = .;

    /* The variables stay where CCE's were while the program leaves room, else further on, to the cache's lines the same.
     * Between the program and them is room for new code. */
    . = MAX(ALIGN(. + 8, 16) - 8, 0x06051608);
    .variables (NOLOAD) : {
        *(.bss)
    }
    /* The drawing library's contexts are at 06057800 */
    ASSERT(. <= 0x06057800, "the race program and its variables run into 06057800: too much new code")

    /* More variables (src/race/ram.s), in the 16 KB between the drawing order and the models that CCE kept for a mark a
     * depth (BUCKET_FLAGS). The first 4 KB of them are the notes' (BUCKET_NOTES). */
    . = 0x06066000;
    .far (NOLOAD) : {
        *(.far)
        *(.bss.far)  /* C code's: FAR */
    }
    ASSERT(. <= 0x06069000, "the race's far variables run into the models")

    /DISCARD/ : {
        *(.comment)
        *(.note*)
        *(.eh_frame)
        *(.data*)
    }
}
