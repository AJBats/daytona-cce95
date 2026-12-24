/* facing_test_mirror: CCE's 06033DC4-06033DFB
 * Rewrites the instructions of facing_test (and one of the clipper's) for the mirrored course or
 * the normal one, by r4. */
    .global facing_test_mirror
facing_test_mirror:
    mova DAT_06033DE4, r0
    tst r4, r4
    bt .L_06033DCC
    mova DAT_06033DF0, r0
.L_06033DCC:
    mov.l .L_pool_06033ED8, r2
    mov #0x5, r3
.L_06033DD0:
    mov.w @r0+, r1
    mov.w r1, @r2
    dt r3
    bf/s .L_06033DD0
    add #0x2, r2
    mov.l .L_FUN_06034906_06033EDC, r2
    mov.w @r0+, r1
    rts
    mov.w r1, @r2
    nop
    .balign 4
DAT_06033DE4:
    .byte 0x40, 0x11, 0x8B, 0x00
FUN_06033DE8:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x6863
    .balign 4
DAT_06033DF0:
    .byte 0x40, 0x15, 0x89, 0x00
FUN_06033DF4:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x686B
