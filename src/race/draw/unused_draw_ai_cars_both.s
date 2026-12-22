/* unused_draw_ai_cars_both: CCE's 0603E488-0603E4A3
 * Has both CPUs draw the computer's cars. Nothing calls it. */
    .global unused_draw_ai_cars_both
unused_draw_ai_cars_both:
    sts.l pr, @-r15
    mov.l .L_attract_slave_draw_0603E4F0, r4
    mov.l .L_pool_0603E4F4, r0
    jsr @r0
    nop
    mov.l .L_draw_ai_cars_0603E4F8, r0
    jsr @r0
    nop
    mov.l .L_pool_0603E4FC, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
