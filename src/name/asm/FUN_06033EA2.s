/* FUN_06033EA2: CCE's 06033EA2-06033EC3
 * Nothing in the program leads here. */
    .global FUN_06033EA2
FUN_06033EA2:
    cmp/ge r6, r4
    bt .L_06033EA8
    mov r6, r4
.L_06033EA8:
    cmp/ge r5, r4
    bt .L_06033E30
    rts
    mov r5, r4
.L_06033EB0:
    cmp/ge r6, r4
    bt .L_06033EB6
    mov r6, r4
.L_06033EB6:
    cmp/ge r5, r4
    bt .L_06033EBC
    mov r5, r4
.L_06033EBC:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
