/* FUN_0602C366: CCE's 0602C366-0602C377
 * Nothing in the program leads here. */
    .global FUN_0602C366
FUN_0602C366:
    mov #0x10, r3
    mov.l .L_pool_0602C3DC, r7
    sts.l pr, @-r15
    bsr unused_draw_text
    mov.l r3, @-r15
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
