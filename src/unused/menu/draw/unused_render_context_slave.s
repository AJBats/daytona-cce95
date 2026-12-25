/* unused_render_context_slave: CCE's 06038158-06038167
 * Fills the slave CPU's render context (06057C00) from its template. FUN_060453C8, after it, does
 * the master's (06057800). Only CCE code nothing calls comes in by these two;
 * render_setup_one_player uses render_context_init, below. */
    .global unused_render_context_slave
unused_render_context_slave:
    mov.l .L_DAT_0603824C_06038160, r4
    mov.l .L_FUN_06057C00_06038164, r14
    bra render_context_init
    nop
    .balign 4
.L_DAT_0603824C_06038160:
    .4byte DAT_0603824C
.L_FUN_06057C00_06038164:
    .4byte FUN_06057C00
