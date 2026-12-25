/* unused_facing_test_mirror: CCE's 06038A6C-06038AA3
 * Rewrites the instructions of facing_test (and one of the clipper's) for the mirrored course or
 * the normal one, by r4. */
    .global unused_facing_test_mirror
unused_facing_test_mirror:
    mova DAT_06038A8C, r0
    tst r4, r4
    bt .L_06038A74
    mova DAT_06038A98, r0
.L_06038A74:
    mov.l .L_FUN_06038A62_06038B80, r2
    mov #0x5, r3
.L_06038A78:
    mov.w @r0+, r1
    mov.w r1, @r2
    dt r3
    bf/s .L_06038A78
    add #0x2, r2
    mov.l .L_FUN_060395AE_06038B84, r2
    mov.w @r0+, r1
    rts
    mov.w r1, @r2
    nop
    .balign 4
DAT_06038A8C:
    .byte 0x40, 0x11, 0x8B, 0x00
FUN_06038A90:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x6863
    .balign 4
DAT_06038A98:
    .byte 0x40, 0x15, 0x89, 0x00
FUN_06038A9C:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x686B
