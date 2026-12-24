/* FUN_06033E34: CCE's 06033E34-06033E61
 * Nothing in the program leads here. */
    .global FUN_06033E34
FUN_06033E34:
    cmp/ge r7, r4
    bt .L_06033E3A
    mov r7, r4
.L_06033E3A:
    cmp/ge r6, r4
    bt .L_06033E40
    mov r6, r4
.L_06033E40:
    cmp/ge r5, r4
    bt .L_06033E30
    rts
    mov r5, r4
.L_06033E48:
    cmp/ge r7, r4
    bt .L_06033E4E
    mov r7, r4
.L_06033E4E:
    cmp/ge r6, r4
    bt .L_06033E54
    mov r6, r4
.L_06033E54:
    cmp/ge r5, r4
    bt .L_06033E5A
    mov r5, r4
.L_06033E5A:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
