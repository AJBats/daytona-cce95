/* FUN_06057C3C: CCE's 06057C3C-06057C4F
 * Nothing in the program leads here. */
    .global FUN_06057C3C
FUN_06057C3C:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    bsr FUN_06057998
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_06057C8C, r2
    mov.l @(4, r15), r5
    mov.l @r2, r3
