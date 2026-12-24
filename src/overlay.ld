/* A program of the game that loads over the last one, at the address the main program loads them all. */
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

    /DISCARD/ : {
        *(.comment)
        *(.note*)
        *(.eh_frame)
        *(.data*)
        *(.bss*)
    }
}
