/* FUN_06057C50: CCE's 06057C50-06057C5F
 * Nothing in the program leads here. */
    .global FUN_06057C50
FUN_06057C50:
    mov.l @r15, r4
    mov.l @(36, r3), r1
    jsr @r1
    nop
    mov.l @(8, r15), r4
    add #0xC, r15
    bra backup_unlock
    lds.l @r15+, pr
