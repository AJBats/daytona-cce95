/* FUN_0602DF2C: CCE's 0602DF2C-0602DF6F
 * Nothing in the program leads here. */
    .global FUN_0602DF2C
FUN_0602DF2C:
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov.l .L_render_start_each_0602DF64, r0
    jsr @r0
    nop
    mov.l .L_draw_ring_0602DF68, r0
    jsr @r0
    nop
    mov.l .L_link_commands_0602DF6C, r0
    jsr @r0
    nop
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_render_start_each_0602DF64:
    .4byte render_start_each
.L_draw_ring_0602DF68:
    .4byte draw_ring
.L_link_commands_0602DF6C:
    .4byte link_commands
