/* FUN_0602EC08: CCE's 0602EC08-0602EC25 */
    .global FUN_0602EC08
FUN_0602EC08:
    sts.l pr, @-r15
    mov #0x70, r3
    mov.l .L_pool_0602ECD8, r2
    mov #0x32, r7
    mov.l .L_FUN_06028B80_0602ECDC, r1
    mov #0x2E, r6
    mov.l r3, @-r15
    mov #0x1E, r5
    mov.l r2, @-r15
    jsr @r1
    mov #0x27, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
