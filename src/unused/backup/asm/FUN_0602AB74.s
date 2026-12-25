/* FUN_0602AB74: CCE's 0602AB74-0602ABED
 * Nothing in the program leads here. */
    .global FUN_0602AB74
FUN_0602AB74:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_colour_cycle_place_0602AC8C, r12
    mov.l .L_colour_cycle_speed_0602AC90, r1
    mov.l @r1, r3
    mov.b @r12, r2
    add r3, r2
    mov.b r2, @r12
    mov #0x1E, r3
    mov.b @r12, r0
    extu.b r0, r0
    cmp/gt r3, r0
    bf/s .L_0602AB9E
    mov #0x1, r11
    mov #0x0, r0
    mov.b r0, @r12
.L_0602AB9E:
    mov #0x41, r13
    mov.l .L_colour_cycles_1_0602AC94, r14
    mov #0x64, r9
    mov.l .L_unused_set_cycled_colour_0602AC98, r10
.L_0602ABA6:
    mov r14, r6
    mov.b @r12, r7
    mov #0x1E, r5
    extu.b r7, r7
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.b @r12, r7
    mov #0x1E, r5
    add #0x3C, r14
    extu.b r7, r7
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.b @r12, r7
    mov #0x1E, r5
    add #0x3C, r14
    extu.b r7, r7
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x3, r11
    add #0x1, r13
    exts.b r11, r3
    cmp/ge r9, r3
    bf/s .L_0602ABA6
    add #0x3C, r14
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
