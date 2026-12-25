/* unused_draw_billboard_tall_call: CCE's 0604687E-060468AB
 * Calls unused_draw_billboard_tall. Nothing calls it. */
    .global unused_draw_billboard_tall_call
unused_draw_billboard_tall_call:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr unused_draw_billboard_tall
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    nop
.L_wpool_060468A2:
    .2byte 0xFF00
    .balign 4
.L_pool_060468A4:
    .4byte RENDER_MASTER
.L_pool_060468A8:
    .4byte RENDER_SLAVE
