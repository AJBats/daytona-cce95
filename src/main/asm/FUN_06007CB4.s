/* FUN_06007CB4: CCE's 06007CB4-06007CCB
 * Nothing in the program leads here. */
    .global FUN_06007CB4
FUN_06007CB4:
    mov.l r14, @-r15
    mov #0x1, r3
    mov.l .L_DAT_06013368_06007D64, r2
    mov #0x0, r14
    mov.l .L_DAT_0601336A_06007D6C, r1
    mov r14, r4
    mov.b r3, @r2
    mov.l .L_DAT_06013369_06007D68, r3
    mov.b r14, @r3
    mov.b r14, @r1
    bra FUN_06007C90
    mov.l @r15+, r14
