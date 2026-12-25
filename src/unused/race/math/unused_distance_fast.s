/* unused_distance_fast: CCE's 0603FC84-0603FCC3
 * r0 = the distance between the points at r4 and r5. Nothing calls it. */
    .global unused_distance_fast
unused_distance_fast:
    mov.l @(0, r4), r0
    mov.l @(0, r5), r1
    mov.l @(4, r4), r2
    mov.l @(4, r5), r3
    sub r0, r1
    sub r2, r3
    mov.l @(8, r4), r0
    mov.l @(8, r5), r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    sub r0, r2
    dmuls.l r2, r2
    mov r15, r7
    mac.l @r15+, @r7+
    mac.l @r15+, @r7+
    mov.l .L_pool_0603FF3C, r2
    sts mach, r1
    cmp/ge r2, r1
    bt .L_0603FCB2
    sts macl, r4
    mov.l .L_square_root_fast_0603FF40, r0
    jmp @r0
    xtrct r1, r4
.L_0603FCB2:
    sts.l pr, @-r15
    mov.l .L_square_root_fast_0603FF40, r0
    jsr @r0
    mov r1, r4
    lds.l @r15+, pr
    shll8 r0
    rts
    add #0x7F, r0
    nop
