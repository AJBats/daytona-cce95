/* link_player: CCE's 060351F0-0603521F
 * Which player this console is in the link, 0 or 1. */
    .global link_player
link_player:
    sts.l pr, @-r15
    mov.l .L_pool_06035248, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06035208
    mov.l .L_pool_0603524C, r1
    mov.l @r1, r2
    jsr @r2
    nop
    tst r0, r0
    bra .L_06035216
    movt r4
.L_06035208:
    mov.l .L_pool_06035250, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_06035214
    bra .L_06035216
    mov #0x1, r4
.L_06035214:
    mov #0x0, r4
.L_06035216:
    mov.l .L_pool_06035254, r3
    mov.b r4, @r3
    lds.l @r15+, pr
    rts
    mov r4, r0
