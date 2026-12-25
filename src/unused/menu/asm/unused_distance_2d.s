/* unused_distance_2d: CCE's 0603AB80-0603ABD3
 * The same code as the race program's unused_distance_2d.
 * Nothing in the program leads here. */
    .global unused_distance_2d
unused_distance_2d:
    sub r6, r4
    sub r7, r5
    tst r4, r4
    bt .L_0603ABC0
    tst r5, r5
    bt .L_0603ABCA
    sts.l pr, @-r15
    bsr unused_atan2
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
.L_DAT_0603F020_0603ABB0:
    .4byte DAT_0603F020
.L_pool_0603ABB4:
    .4byte 0x00004000
.L_pool_0603ABB8:
    .4byte 0x00008000
.L_pool_0603ABBC:
    .4byte 0xFFFFC000
.L_0603ABC0:
    cmp/pz r5
    bt .L_0603ABC6
    neg r5, r5
.L_0603ABC6:
    rts
    mov r5, r0
.L_0603ABCA:
    cmp/pz r4
    bt .L_0603ABD0
    neg r4, r4
.L_0603ABD0:
    rts
    mov r4, r0
