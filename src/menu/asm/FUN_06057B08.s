/* FUN_06057B08: CCE's 06057B08-06057B39 */
    .global FUN_06057B08
FUN_06057B08:
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l r4, @(8, r15)
    mov.l r5, @(4, r15)
    mov.l r6, @r15
    bsr FUN_06057998
    nop
    mov.l r0, @(12, r15)
    mov.l .L_pool_06057C8C, r2
    mov.l @r2, r3
    mov.l @r15, r6
    mov.l @(12, r3), r1
    mov.l @(4, r15), r5
    mov.l @(8, r15), r4
    jsr @r1
    nop
    mov.l r0, @r15
    mov.l @(12, r15), r4
    bsr FUN_060579E8
    nop
    mov.l @r15, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
