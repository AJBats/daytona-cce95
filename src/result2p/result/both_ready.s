/* both_ready: CCE's 060286D8-06028763
 * Marks each player who has pressed a button. Returns 1 when both have or the time is up. */
    .global both_ready
both_ready:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x1, r11
    mov.w .L_wpool_060287D6, r12
    mov #0x2, r10
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060287DC, r8
    mov.l .L_pool_060287E0, r9
.L_060286F6:
    mov r14, r3
    mov r14, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r9, r3
    mov.w @r3, r1
    extu.w r1, r1
    tst r12, r1
    bt .L_06028732
    mov r13, r3
    add #0xE, r3
    add r14, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_06028732
    mov #0x1, r5
    bsr draw_player_mark
    mov r14, r4
    mov #0x3, r6
    mov.l .L_pool_060287E4, r2
    mov #0x1, r5
    mov.b @r2, r4
    jsr @r8
    extu.b r4, r4
    mov r13, r3
    add #0xE, r3
    add r14, r3
    mov.b r11, @r3
.L_06028732:
    add #0x1, r14
    cmp/ge r10, r14
    bf .L_060286F6
    mov.l .L_time_left_060287E8, r2
    mov.w @r2, r3
    tst r3, r3
    bt .L_0602874C
    mov.b @(14, r13), r0
    extu.b r0, r3
    mov.b @(15, r13), r0
    extu.b r0, r0
    tst r0, r3
    bt .L_06028750
.L_0602874C:
    bra .L_06028752
    mov #0x1, r0
.L_06028750:
    mov #0x0, r0
.L_06028752:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
