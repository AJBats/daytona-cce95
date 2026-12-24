/* run_vblank_routines: CCE's 06005790-06005819
 * Calls the up to four routines in vblank_routines, r4 = frame_ready. */
    .global run_vblank_routines
run_vblank_routines:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_vblank_routines_on_060058A4, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_0600580A
    mov #0x0, r12
    mov.l .L_vblank_routines_060058A8, r4
    mov #0x4, r9
    mov.l .L_call_r5_060058AC, r10
    mov r4, r14
    mov.l .L_frame_ready_060058B0, r11
    mov r4, r13
.L_060057B4:
    mov.l @r13, r0
    tst r0, r0
    bt .L_060057C2
    mov.l @r14, r5
    mov.b @r11, r4
    jsr @r10
    extu.b r4, r4
.L_060057C2:
    add #0x1, r12
    add #0x4, r13
    mov.l @r13, r0
    tst r0, r0
    bt/s .L_060057D6
    add #0x4, r14
    mov.l @r14, r5
    mov.b @r11, r4
    jsr @r10
    extu.b r4, r4
.L_060057D6:
    add #0x1, r12
    add #0x4, r13
    mov.l @r13, r0
    tst r0, r0
    bt/s .L_060057EA
    add #0x4, r14
    mov.l @r14, r5
    mov.b @r11, r4
    jsr @r10
    extu.b r4, r4
.L_060057EA:
    add #0x1, r12
    add #0x4, r13
    mov.l @r13, r0
    tst r0, r0
    bt/s .L_060057FE
    add #0x4, r14
    mov.l @r14, r5
    mov.b @r11, r4
    jsr @r10
    extu.b r4, r4
.L_060057FE:
    add #0x1, r12
    add #0x4, r14
    extu.w r12, r3
    cmp/ge r9, r3
    bf/s .L_060057B4
    add #0x4, r13
.L_0600580A:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
