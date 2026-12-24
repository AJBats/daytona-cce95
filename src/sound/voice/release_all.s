/* release_all: CCE's 4408-4421
 * The fastest release for every slot. */
    .global release_all
release_all:
    lea 0x100000.l, a5
    lea 0xb(a5), a1
    moveq #31, d7
.L_4414:
    ori.b #0x1f, (a1)
    lea 0x20(a1), a1
    dbra d7, .L_4414
    rts
