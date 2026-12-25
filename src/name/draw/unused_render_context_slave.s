/* unused_render_context_slave: CCE's 060334B0-060334BF
 * Fills the slave CPU's render context (06057C00) from its template. render_setup_one_player uses
 * render_context_init, below. */
    .global unused_render_context_slave
unused_render_context_slave:
    mov.l .L_DAT_060335A4_060334B8, r4
    mov.l .L_pool_060334BC, r14
    bra render_context_init
    nop
    .balign 4
.L_DAT_060335A4_060334B8:
    .4byte DAT_060335A4
.L_pool_060334BC:
    .4byte RENDER_SLAVE
