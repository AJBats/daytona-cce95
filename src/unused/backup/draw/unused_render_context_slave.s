/* unused_render_context_slave: CCE's 0602D718-0602D727
 * Fills the slave CPU's render context (06057C00) from its template. render_setup_one_player uses
 * render_context_init, below. */
    .global unused_render_context_slave
unused_render_context_slave:
    mov.l .L_DAT_0602D80C_0602D720, r4
    mov.l .L_pool_0602D724, r14
    bra FUN_0602D72C
    nop
    .balign 4
.L_DAT_0602D80C_0602D720:
    .4byte DAT_0602D80C
.L_pool_0602D724:
    .4byte RENDER_SLAVE
