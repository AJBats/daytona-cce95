/* FUN_0602B1C6: CCE's 0602B1C6-0602B1E7
 * Nothing in the program leads here. */
    .global FUN_0602B1C6
FUN_0602B1C6:
    cmp/ge r6, r4
    bt .L_0602B1CC
    mov r6, r4
.L_0602B1CC:
    cmp/ge r5, r4
    bt .L_0602B154
    rts
    mov r5, r4
.L_0602B1D4:
    cmp/ge r6, r4
    bt .L_0602B1DA
    mov r6, r4
.L_0602B1DA:
    cmp/ge r5, r4
    bt .L_0602B1E0
    mov r5, r4
.L_0602B1E0:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
