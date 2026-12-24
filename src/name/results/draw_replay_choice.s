/* draw_replay_choice: CCE's 06029112-06029185
 * Draws the two answers to the replay question, the one r4 says lit. */
    .global draw_replay_choice
draw_replay_choice:
    exts.b r4, r0
    mov.l r14, @-r15
    cmp/eq #0x1, r0
    mov.l r13, @-r15
    mov #0x3, r13
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_draw_picture_06029260, r10
    mov.l .L_pool_06029254, r11
    mov.l .L_pool_06029268, r12
    mov.l .L_pool_0602926C, r9
    bf/s .L_0602914C
    mov #0x8, r14
    mov #0x40, r2
    mov.l r2, @-r15
    mov #0x32, r7
    mov.l r11, @-r15
    mov #0x3C, r6
    mov.l r13, @-r15
    mov r12, r5
    mov.l r14, @-r15
    jsr @r10
    mov r9, r4
    mov #0x50, r3
    bra .L_06029164
    mov.l r3, @-r15
.L_0602914C:
    mov #0x50, r3
    mov #0x32, r7
    mov.l r3, @-r15
    mov #0x3C, r6
    mov.l r11, @-r15
    mov r12, r5
    mov.l r13, @-r15
    mov.l r14, @-r15
    jsr @r10
    mov r9, r4
    mov #0x40, r2
    mov.l r2, @-r15
.L_06029164:
    mov.l r11, @-r15
    mov #0x32, r7
    mov.l .L_pool_06029270, r4
    mov #0x47, r6
    mov.l r13, @-r15
    mov.l r14, @-r15
    jsr @r10
    mov r12, r5
    add #0x20, r15
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
