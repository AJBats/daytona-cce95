/* One of the game's programs. tools/build_prog.py gives program_base, the address it runs at. */
OUTPUT_FORMAT("elf32-sh")
OUTPUT_ARCH(sh)

SECTIONS
{
    . = program_base;

    .text : {
        *(.text*)
    }

    /* Constants of C code, when there is some. */
    .rodata : {
        *(.rodata*)
    }

    /DISCARD/ : {
        *(.comment)
        *(.note*)
        *(.eh_frame)
        *(.data*)
        *(.bss*)
    }
}
