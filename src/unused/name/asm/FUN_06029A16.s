/* FUN_06029A16: CCE's 06029A16-06029A2B
 * Nothing in the program leads here. */
    .global FUN_06029A16
FUN_06029A16:
    sts.l pr, @-r15
    mov.l .L_render_start_both_06029AB4, r3
    jsr @r3
    nop
    bsr draw_initials
    nop
    bsr draw_ring
    nop
    mov.l .L_link_commands_call_06029AB8, r2
    jmp @r2
    lds.l @r15+, pr
