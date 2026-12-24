/* FUN_06029836: CCE's 06029836-060298B3
 * Nothing in the program leads here. */
    .global FUN_06029836
FUN_06029836:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r14
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x10, r10
    sts.l pr, @-r15
    add #-0x14, r15
    mov r15, r13
.L_0602984A:
    extu.w r14, r12
    mov.l .L_pool_060298B0, r2
    extu.w r4, r11
    neg r12, r0
    mov r0, r3
    add #0xF, r3
    add r13, r3
    mov r12, r1
    jsr @r2
    mov r11, r0
    and #0x1, r0
    mov.l .L_pool_060298B0, r2
    add #0x1, r14
    add #0x30, r0
    extu.w r14, r12
    mov.b r0, @r3
    mov r12, r1
    neg r12, r0
    mov r0, r3
    add #0xF, r3
    add r13, r3
    jsr @r2
    mov r11, r0
    and #0x1, r0
    add #0x30, r0
    mov.b r0, @r3
    add #0x1, r14
    extu.w r14, r3
    cmp/ge r10, r3
    bf .L_0602984A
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
.L_wpool_060298A4:
    .2byte 0x00C9
    .2byte 0xFFFF
    .balign 4
.L_pool_060298A8:
    .4byte main_divide_long
.L_divide_long_060298AC:
    .4byte divide_long
.L_pool_060298B0:
    .4byte main_shift_right_signed
