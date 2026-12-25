/* FUN_06038ADC: CCE's 06038ADC-06038B09
 * Nothing in the program leads here. */
    .global FUN_06038ADC
FUN_06038ADC:
    cmp/ge r7, r4
    bt .L_06038AE2
    mov r7, r4
.L_06038AE2:
    cmp/ge r6, r4
    bt .L_06038AE8
    mov r6, r4
.L_06038AE8:
    cmp/ge r5, r4
    bt .L_06038AD8
    rts
    mov r5, r4
.L_06038AF0:
    cmp/ge r7, r4
    bt .L_06038AF6
    mov r7, r4
.L_06038AF6:
    cmp/ge r6, r4
    bt .L_06038AFC
    mov r6, r4
.L_06038AFC:
    cmp/ge r5, r4
    bt .L_06038B02
    mov r5, r4
.L_06038B02:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
