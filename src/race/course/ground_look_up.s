/* ground_look_up: CCE's 06036A70-06036AA7
 * ground_find, then its height, or how deep the point is if it's a wall. */
    .global ground_look_up
ground_look_up:
    sts.l pr, @-r15
    mov r6, r13
    shll2 r4
    shll2 r4
    shll2 r5
    bsr ground_find
    shll2 r5
    tst r0, r0
    bt .L_06036AA2
    mov.w @(0, r6), r0
    mov r13, r7
    mov.w r0, @(16, r7)
    cmp/eq #0x0, r0
    bf .L_06036A94
    bsr wall_depth
    or r8, r11
    bra .L_06036A9A
    nop
.L_06036A94:
    bsr ground_height
    nop
    mov.l @(28, r3), r0
.L_06036A9A:
    lds.l @r15+, pr
    mov.l r0, @(12, r7)
    rts
    mov #-0x1, r0
.L_06036AA2:
    lds.l @r15+, pr
    rts
    nop
