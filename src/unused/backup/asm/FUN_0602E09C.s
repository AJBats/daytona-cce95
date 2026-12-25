/* FUN_0602E09C: CCE's 0602E09C-0602E0C9
 * Nothing in the program leads here. */
    .global FUN_0602E09C
FUN_0602E09C:
    cmp/ge r7, r4
    bt .L_0602E0A2
    mov r7, r4
.L_0602E0A2:
    cmp/ge r6, r4
    bt .L_0602E0A8
    mov r6, r4
.L_0602E0A8:
    cmp/ge r5, r4
    bt .L_0602E098
    rts
    mov r5, r4
.L_0602E0B0:
    cmp/ge r7, r4
    bt .L_0602E0B6
    mov r7, r4
.L_0602E0B6:
    cmp/ge r6, r4
    bt .L_0602E0BC
    mov r6, r4
.L_0602E0BC:
    cmp/ge r5, r4
    bt .L_0602E0C2
    mov r5, r4
.L_0602E0C2:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
