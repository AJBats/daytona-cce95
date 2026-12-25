/* FUN_060334C0: CCE's 060334C0-060334C3
 * Nothing in the program leads here. */
    .global FUN_060334C0
FUN_060334C0:
    mov.l .L_DAT_060334E4_0603368C, r4
    mov.l .L_pool_06033690, r14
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
    .balign 4
.L_DAT_060334E4_0603368C:
    .4byte DAT_060334E4
.L_pool_06033690:
    .4byte RENDER_MASTER
