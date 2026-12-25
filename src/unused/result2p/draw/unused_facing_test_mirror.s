/* unused_facing_test_mirror: CCE's 0602B0E8-0602B11F
 * Rewrites the instructions of facing_test (and one of the clipper's) for the mirrored course or
 * the normal one, by r4. */
    .global unused_facing_test_mirror
unused_facing_test_mirror:
    mova DAT_0602B108, r0
    tst r4, r4
    bt .L_0602B0F0
    mova DAT_0602B114, r0
.L_0602B0F0:
    mov.l .L_FUN_0602B0DE_0602B1FC, r2
    mov #0x5, r3
.L_0602B0F4:
    mov.w @r0+, r1
    mov.w r1, @r2
    dt r3
    bf/s .L_0602B0F4
    add #0x2, r2
    mov.l .L_FUN_0602BC2A_0602B200, r2
    mov.w @r0+, r1
    rts
    mov.w r1, @r2
    nop
    .balign 4
DAT_0602B108:
    .byte 0x40, 0x11, 0x8B, 0x00
FUN_0602B10C:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x6863
    .balign 4
DAT_0602B114:
    .byte 0x40, 0x15, 0x89, 0x00
FUN_0602B118:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x686B
