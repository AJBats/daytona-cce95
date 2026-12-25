/* load_ghosts: CCE's 0603799C-06037A01
 * The same code as the backup program's load_ghosts.
 * Nothing in the program leads here. */
    .global load_ghosts
load_ghosts:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l r11, @-r15
    mov r12, r13
    mov.l r10, @-r15
    mov #0x1, r11
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_ghosts_differ_06037AC4, r8
    mov.l .L_ghosts_sum_right_06037AC8, r9
    mov.l .L_read_ghosts_06037ACC, r10
.L_060379B8:
    jsr @r10
    nop
    mov r0, r14
    extu.b r14, r3
    tst r3, r3
    bf .L_060379E0
    jsr @r9
    nop
    tst r0, r0
    bt .L_060379D0
    bra .L_060379D2
    mov r12, r14
.L_060379D0:
    mov r11, r14
.L_060379D2:
    jsr @r8
    nop
    tst r0, r0
    bt/s .L_060379E0
    add #0x1, r13
    mov #0x1, r3
    or r3, r14
.L_060379E0:
    extu.b r14, r3
    tst r3, r3
    bt .L_060379EE
    extu.b r13, r2
    mov #0x3, r3
    cmp/ge r3, r2
    bf .L_060379B8
.L_060379EE:
    mov r14, r0
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
