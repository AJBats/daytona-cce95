/* unused_render_setup_two_player_call: CCE's 06033664-06033693
 * Calls render_setup_two_player. */
    .global unused_render_setup_two_player_call
unused_render_setup_two_player_call:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr FUN_06033694
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r14
    rts
    nop
    .balign 4
.L_DAT_060334E4_0603368C:
    .4byte DAT_060334E4
.L_pool_06033690:
    .4byte RENDER_MASTER
