/* load_ghosts: CCE's 0602E78C-0602E7F1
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
    mov.l .L_ghosts_differ_0602E8B4, r8
    mov.l .L_ghosts_sum_right_0602E8B8, r9
    mov.l .L_read_ghosts_0602E8BC, r10
.L_0602E7A8:
    jsr @r10
    nop
    mov r0, r14
    extu.b r14, r3
    tst r3, r3
    bf .L_0602E7D0
    jsr @r9
    nop
    tst r0, r0
    bt .L_0602E7C0
    bra .L_0602E7C2
    mov r12, r14
.L_0602E7C0:
    mov r11, r14
.L_0602E7C2:
    jsr @r8
    nop
    tst r0, r0
    bt/s .L_0602E7D0
    add #0x1, r13
    mov #0x1, r3
    or r3, r14
.L_0602E7D0:
    extu.b r14, r3
    tst r3, r3
    bt .L_0602E7DE
    extu.b r13, r2
    mov #0x3, r3
    cmp/ge r3, r2
    bf .L_0602E7A8
.L_0602E7DE:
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
