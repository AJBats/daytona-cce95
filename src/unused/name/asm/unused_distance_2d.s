/* unused_distance_2d: CCE's 06035ED8-06035F2B
 * The same code as the race program's unused_distance_2d.
 * Nothing in the program leads here. */
    .global unused_distance_2d
unused_distance_2d:
    sub r6, r4
    sub r7, r5
    tst r4, r4
    bt .L_06035F18
    tst r5, r5
    bt .L_06035F22
    sts.l pr, @-r15
    bsr unused_atan2
    mov.l r4, @-r15
    bsr FUN_06035D78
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
.L_DAT_0603A378_06035F08:
    .4byte DAT_0603A378
.L_pool_06035F0C:
    .4byte 0x00004000
.L_pool_06035F10:
    .4byte 0x00008000
.L_pool_06035F14:
    .4byte 0xFFFFC000
.L_06035F18:
    cmp/pz r5
    bt .L_06035F1E
    neg r5, r5
.L_06035F1E:
    rts
    mov r5, r0
.L_06035F22:
    cmp/pz r4
    bt .L_06035F28
    neg r4, r4
.L_06035F28:
    rts
    mov r4, r0
