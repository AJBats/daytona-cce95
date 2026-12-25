/* FUN_0602B158: CCE's 0602B158-0602B185
 * Nothing in the program leads here. */
    .global FUN_0602B158
FUN_0602B158:
    cmp/ge r7, r4
    bt .L_0602B15E
    mov r7, r4
.L_0602B15E:
    cmp/ge r6, r4
    bt .L_0602B164
    mov r6, r4
.L_0602B164:
    cmp/ge r5, r4
    bt .L_0602B154
    rts
    mov r5, r4
.L_0602B16C:
    cmp/ge r7, r4
    bt .L_0602B172
    mov r7, r4
.L_0602B172:
    cmp/ge r6, r4
    bt .L_0602B178
    mov r6, r4
.L_0602B178:
    cmp/ge r5, r4
    bt .L_0602B17E
    mov r5, r4
.L_0602B17E:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
