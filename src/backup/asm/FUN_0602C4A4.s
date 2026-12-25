/* FUN_0602C4A4: CCE's 0602C4A4-0602C52F
 * Nothing in the program leads here. */
    .global FUN_0602C4A4
FUN_0602C4A4:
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
.L_0602C4B8:
    mov.l .L_pool_0602C52C, r2
    extu.w r14, r12
    neg r12, r0
    mov r0, r3
    add #0xF, r3
    add r13, r3
    extu.w r4, r11
    mov r12, r1
    jsr @r2
    mov r11, r0
    mov.l .L_pool_0602C52C, r2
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
    bf .L_0602C4B8
    mov #0x10, r0
    mov #0x0, r3
    mov.b r3, @(r0, r13)
    mov.l @(44, r15), r2
    mov.l r2, @-r15
    bsr unused_draw_text
    mov r13, r4
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602C512:
    .2byte 0x1000
    .balign 4
.L_pool_0602C514:
    .4byte MAP_NBG2
.L_pool_0602C518:
    .4byte MAP_NBG2_RIGHT
.L_pool_0602C51C:
    .4byte MAP_NBG3
.L_pool_0602C520:
    .4byte MAP_NBG3_RIGHT
.L_pool_0602C524:
    .4byte main_divide_long
.L_unused_divide_long_0602C528:
    .4byte unused_divide_long
.L_pool_0602C52C:
    .4byte main_shift_right_signed
