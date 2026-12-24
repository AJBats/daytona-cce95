/* render_context_init: CCE's 060334C4-060334E3
 * Fills the render context r14 from its template r4 (48 longs) and works out the rest of it. */
    .global render_context_init
render_context_init:
    sts.l pr, @-r15
    mov r14, r2
    mov #0x30, r7
.L_060334CA:
    mov.l @r4+, r0
    mov.l r0, @r2
    dt r7
    bf/s .L_060334CA
    add #0x4, r2
    bsr set_lens_ratio
    ldc r14, gbr
    bsr facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    nop
