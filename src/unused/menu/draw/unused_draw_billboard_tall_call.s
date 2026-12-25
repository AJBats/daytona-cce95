/* unused_draw_billboard_tall_call: CCE's 0603961E-0603964B
 * Calls unused_draw_billboard_tall. Nothing calls it. */
    .global unused_draw_billboard_tall_call
unused_draw_billboard_tall_call:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    bsr unused_draw_billboard_tall
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    nop
.L_wpool_06039642:
    .2byte 0xFF00
    .balign 4
.L_DAT_06057800_06039644:
    .4byte DAT_06057800
.L_FUN_06057C00_06039648:
    .4byte FUN_06057C00
