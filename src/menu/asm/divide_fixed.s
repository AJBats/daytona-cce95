/* divide_fixed: CCE's 0603AE70-0603AE8B
 * The same code as the race program's divide_fixed.
 * Nothing in the program leads here. */
    .global divide_fixed
divide_fixed:
    mov.w .L_wpool_0603AE84, r2
    mov r4, r3
    mov.l r5, @(0, r2)
    shlr16 r3
    exts.w r3, r3
    mov.l r3, @(16, r2)
    shll16 r4
    mov.l r4, @(20, r2)
    rts
    mov.l @(28, r2), r0
.L_wpool_0603AE84:
    .2byte 0xFF00
    .2byte 0x0009
    .balign 4
.L_pool_0603AE88:
    .4byte 0xFFFFFF00
