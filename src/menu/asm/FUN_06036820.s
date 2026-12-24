/* FUN_06036820: CCE's 06036820-06036831
 * Nothing in the program leads here. */
    .global FUN_06036820
FUN_06036820:
    mov.l .L_pool_06036910, r3
    mov #0x0, r5
    mov.l .L_DAT_060539C8_0603690C, r2
    mov r3, r6
    mov.l .L_DAT_060410D8_06036924, r7
    mov.l r3, @r2
    mov.l .L_FUN_06037104_06036928, r3
    jmp @r3
    mov #0x1, r4
