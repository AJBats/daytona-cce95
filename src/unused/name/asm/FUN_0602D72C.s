/* FUN_0602D72C: CCE's 0602D72C-0602D80F
 * Nothing in the program leads here. */
    .global FUN_0602D72C
FUN_0602D72C:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x7, r13
    mov.l r11, @-r15
    mov #0xA, r11
    mov.l r10, @-r15
    mov #0x0, r10
    mov.l r9, @-r15
    mov r10, r12
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov r15, r8
    add #0x4, r8
    add r8, r13
    mov.l r13, @r15
    mov r13, r14
.L_0602D750:
    mov.l .L_pool_0602D80C, r3
    mov r12, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_0602D76A
    add #0x1, r10
    add #0x30, r9
    bra .L_0602D76E
    mov.b r9, @r14
.L_0602D76A:
    add #0x37, r9
    mov.b r9, @r13
.L_0602D76E:
    add #-0x1, r13
    mov.l .L_pool_0602D80C, r3
    add #-0x1, r14
    add #0x4, r12
    mov r12, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_0602D78E
    add #0x1, r10
    add #0x30, r9
    bra .L_0602D792
    mov.b r9, @r14
.L_0602D78E:
    add #0x37, r9
    mov.b r9, @r13
.L_0602D792:
    add #-0x1, r13
    mov.l .L_pool_0602D80C, r3
    add #-0x1, r14
    add #0x4, r12
    mov r12, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_0602D7B2
    add #0x1, r10
    add #0x30, r9
    bra .L_0602D7B6
    mov.b r9, @r14
.L_0602D7B2:
    add #0x37, r9
    mov.b r9, @r13
.L_0602D7B6:
    add #-0x1, r13
    mov.l .L_pool_0602D80C, r3
    add #-0x1, r14
    add #0x4, r12
    mov r12, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r9
    and r0, r9
    extu.w r9, r2
    cmp/ge r11, r2
    bt/s .L_0602D7D6
    add #0x1, r10
    add #0x30, r9
    bra .L_0602D7DA
    mov.b r9, @r14
.L_0602D7D6:
    add #0x37, r9
    mov.b r9, @r13
.L_0602D7DA:
    add #-0x1, r13
    add #-0x1, r14
    extu.w r10, r3
    mov #0x8, r2
    cmp/ge r2, r3
    bf/s .L_0602D750
    add #0x4, r12
    mov #0x0, r0
    mov.b r0, @(8, r8)
    mov.l @(48, r15), r3
    mov.l r3, @-r15
    bsr draw_text
    mov r8, r4
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_0602D808:
    .4byte main_shift_right_signed
.L_pool_0602D80C:
    .4byte main_shift_right
