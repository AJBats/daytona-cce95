/* unused_draw_model_on_slave_call: CCE's 060384B4-060384D7
 * Calls unused_draw_model_on_slave. Nothing calls it. */
    .global unused_draw_model_on_slave_call
unused_draw_model_on_slave_call:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr unused_draw_model_on_slave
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
