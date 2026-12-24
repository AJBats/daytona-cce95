/* unused_link_player: CCE's 0602A0D8-0602A107
 * Which player this console is in the link, 0 or 1. */
    .global unused_link_player
unused_link_player:
    sts.l pr, @-r15
    mov.l .L_pool_0602A130, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602A0F0
    mov.l .L_pool_0602A134, r1
    mov.l @r1, r2
    jsr @r2
    nop
    tst r0, r0
    bra .L_0602A0FE
    movt r4
.L_0602A0F0:
    mov.l .L_pool_0602A138, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_0602A0FC
    bra .L_0602A0FE
    mov #0x1, r4
.L_0602A0FC:
    mov #0x0, r4
.L_0602A0FE:
    mov.l .L_pool_0602A13C, r3
    mov.b r4, @r3
    lds.l @r15+, pr
    rts
    mov r4, r0
