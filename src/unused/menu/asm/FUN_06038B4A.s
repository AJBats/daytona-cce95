/* FUN_06038B4A: CCE's 06038B4A-06038B6B
 * Nothing in the program leads here. */
    .global FUN_06038B4A
FUN_06038B4A:
    cmp/ge r6, r4
    bt .L_06038B50
    mov r6, r4
.L_06038B50:
    cmp/ge r5, r4
    bt .L_06038AD8
    rts
    mov r5, r4
.L_06038B58:
    cmp/ge r6, r4
    bt .L_06038B5E
    mov r6, r4
.L_06038B5E:
    cmp/ge r5, r4
    bt .L_06038B64
    mov r5, r4
.L_06038B64:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
