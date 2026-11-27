/* The driving bot as one piece at 02400000, the 4 MB cart's RAM (tools/bot_build.py): the header
   first, then code, constants and state, zeros included, as src/bot/loader.c loads DAYTONA/BOT.BIN. */
SECTIONS
{
    . = 0x02400000;
    .blob : {
        *(.text.entry)
        *(.text .text.*)
        *(.rodata .rodata.*)
        *(.data .data.* .sdata .sdata.*)
        *(.bss .bss.* .sbss .sbss.* COMMON)
        . = ALIGN(4);
    }
    /DISCARD/ : { *(.comment) *(.note*) }
}
