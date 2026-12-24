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

    /* The tables and the variables: where CCE's were while the code leaves room, else further on */
    . = MAX(ALIGN(16), 0x0604E138);
    .tables : {
        *(.tables)
    }
    program_end = .;

    . = ALIGN(. + 8, 16) - 8;      /* as CCE's stood to the cache's lines */
    .variables (NOLOAD) : {
        *(.bss)
    }
    /* The drawing library's contexts are at 06057800 */
    ASSERT(. <= 0x06057800, "the race program and its variables run into 06057800: too much new code")

    /DISCARD/ : {
        *(.comment)
        *(.note*)
        *(.eh_frame)
        *(.data*)
    }
}
