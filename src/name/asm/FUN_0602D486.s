/* FUN_0602D486: CCE's 0602D486-0602D497
 * Nothing in the program leads here. */
    .global FUN_0602D486
FUN_0602D486:
    mov #0x10, r3
    mov.l .L_pool_0602D4FC, r7
    sts.l pr, @-r15
    bsr draw_text
    mov.l r3, @-r15
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
