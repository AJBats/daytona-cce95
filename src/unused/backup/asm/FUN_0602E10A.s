/* FUN_0602E10A: CCE's 0602E10A-0602E12B
 * Nothing in the program leads here. */
    .global FUN_0602E10A
FUN_0602E10A:
    cmp/ge r6, r4
    bt .L_0602E110
    mov r6, r4
.L_0602E110:
    cmp/ge r5, r4
    bt .L_0602E098
    rts
    mov r5, r4
.L_0602E118:
    cmp/ge r6, r4
    bt .L_0602E11E
    mov r6, r4
.L_0602E11E:
    cmp/ge r5, r4
    bt .L_0602E124
    mov r5, r4
.L_0602E124:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
