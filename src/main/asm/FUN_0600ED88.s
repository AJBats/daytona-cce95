/* FUN_0600ED88: CCE's 0600ED88-0600EDA9 */
    .global FUN_0600ED88
FUN_0600ED88:
    mov.l .L_DAT_060136EC_0600EDF8, r3
    mov.l @r3, r5
    mov.l @(48, r5), r0
    tst r0, r0
    bf .L_0600ED96
    rts
    mov #-0x7, r0
.L_0600ED96:
    mov.l @(56, r5), r3
    cmp/eq r4, r3
    bt .L_0600EDA0
    rts
    mov #-0x9, r0
.L_0600EDA0:
    mov #0x0, r4
    mov r4, r0
    mov.l r4, @(48, r5)
    rts
    nop
