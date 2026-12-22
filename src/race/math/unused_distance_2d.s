/* unused_distance_2d: CCE's 06047E9C-06047EEF
 * r0 = the distance from (r4, r5) to (r6, r7), by way of its angle. Nothing calls it. */
    .global unused_distance_2d
unused_distance_2d:
    sub r6, r4
    sub r7, r5
    tst r4, r4
    bt .L_06047EDC
    tst r5, r5
    bt .L_06047EE6
    sts.l pr, @-r15
    bsr atan2
    mov.l r4, @-r15
    bsr cosine
    mov r0, r4
    mov #-0x1, r3
    shll8 r3
    mov.l r0, @(0, r3)
    mov.l @r15+, r0
    swap.w r0, r1
    exts.w r1, r1
    mov.l r1, @(16, r3)
    shll16 r0
    mov.l r0, @(20, r3)
    mov.l @(28, r3), r0
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_06047ECC:
    .4byte DAT_0604C33C
.L_pool_06047ED0:
    .4byte 0x00004000
.L_pool_06047ED4:
    .4byte 0x00008000
.L_pool_06047ED8:
    .4byte 0xFFFFC000
.L_06047EDC:
    cmp/pz r5
    bt .L_06047EE2
    neg r5, r5
.L_06047EE2:
    rts
    mov r5, r0
.L_06047EE6:
    cmp/pz r4
    bt .L_06047EEC
    neg r4, r4
.L_06047EEC:
    rts
    mov r4, r0
