/* FUN_06007CCC: CCE's 06007CCC-06007CE3 */
    .global FUN_06007CCC
FUN_06007CCC:
    mov.l .L_DAT_06013368_06007D64, r2
    mov #0x0, r1
    mov.l .L_DAT_06013369_06007D68, r0
    mov #0x2, r3
    mov.b r3, @r2
    mov #0x6, r3
    mov.b r1, @r0
    mov r3, r4
    mov.l .L_DAT_0601336A_06007D6C, r1
    mov.b r3, @r1
    bra FUN_06007C90
    nop
