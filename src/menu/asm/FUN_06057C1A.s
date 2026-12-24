/* FUN_06057C1A: CCE's 06057C1A-06057C3B
 * Nothing in the program leads here. */
    .global FUN_06057C1A
FUN_06057C1A:
    mov.l .L_pool_06057C8C, r2
    mov.l @r15, r6
    mov.l @r2, r3
    mov.l @(4, r15), r5
    mov.l @(32, r3), r1
    mov.l @(8, r15), r4
    jsr @r1
    nop
    mov.l r0, @r15
FUN_06057C2C:
    mov.l @(12, r15), r4
    bsr backup_unlock
    nop
    mov.l @r15, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
