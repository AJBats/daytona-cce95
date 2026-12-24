/* link_player: CCE's 060375C4-060375F3
 * Which player this console is in the link, 0 or 1. */
    .global link_player
link_player:
    sts.l pr, @-r15
    mov.l .L_pool_0603761C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060375DC
    mov.l .L_pool_06037620, r1
    mov.l @r1, r2
    jsr @r2
    nop
    tst r0, r0
    bra .L_060375EA
    movt r4
.L_060375DC:
    mov.l .L_pool_06037624, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_060375E8
    bra .L_060375EA
    mov #0x1, r4
.L_060375E8:
    mov #0x0, r4
.L_060375EA:
    mov.l .L_pool_06037628, r3
    mov.b r4, @r3
    lds.l @r15+, pr
    rts
    mov r4, r0
