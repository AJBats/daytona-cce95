/* unused_render_context_slave: CCE's 0602A7D4-0602A7E3
 * Fills the slave CPU's render context (06057C00) from its template. render_setup_one_player uses
 * render_context_init, below. */
    .global unused_render_context_slave
unused_render_context_slave:
    mov.l .L_DAT_0602A8C8_0602A7DC, r4
    mov.l .L_DAT_06057C00_0602A7E0, r14
    bra render_context_init
    nop
    .balign 4
.L_DAT_0602A8C8_0602A7DC:
    .4byte DAT_0602A8C8
.L_DAT_06057C00_0602A7E0:
    .4byte DAT_06057C00
