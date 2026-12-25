/* FUN_0602954C: CCE's 0602954C-060295D7
 * Nothing in the program leads here. */
    .global FUN_0602954C
FUN_0602954C:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov #0x10, r10
    add #-0x14, r15
    mov r15, r13
.L_06029560:
    mov.l .L_pool_060295D4, r2
    extu.w r14, r12
    neg r12, r0
    mov r0, r3
    add #0xF, r3
    add r13, r3
    extu.w r4, r11
    mov r12, r1
    jsr @r2
    mov r11, r0
    mov.l .L_pool_060295D4, r2
    and #0x1, r0
    add #0x30, r0
    add #0x1, r14
    mov.b r0, @r3
    extu.w r14, r12
    neg r12, r0
    mov r0, r3
    add #0xF, r3
    add r13, r3
    mov r12, r1
    jsr @r2
    mov r11, r0
    and #0x1, r0
    add #0x30, r0
    add #0x1, r14
    mov.b r0, @r3
    extu.w r14, r3
    cmp/ge r10, r3
    bf .L_06029560
    mov #0x10, r0
    mov #0x0, r3
    mov.b r3, @(r0, r13)
    mov.l @(44, r15), r2
    mov.l r2, @-r15
    bsr draw_text
    mov r13, r4
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060295BA:
    .2byte 0x1000
    .balign 4
.L_pool_060295BC:
    .4byte MAP_NBG2
.L_pool_060295C0:
    .4byte MAP_NBG2_RIGHT
.L_pool_060295C4:
    .4byte MAP_NBG3
.L_pool_060295C8:
    .4byte MAP_NBG3_RIGHT
.L_pool_060295CC:
    .4byte main_divide_long
.L_divide_long_060295D0:
    .4byte divide_long
.L_pool_060295D4:
    .4byte main_shift_right_signed
