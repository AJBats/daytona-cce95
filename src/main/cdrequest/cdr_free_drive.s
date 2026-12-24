/* cdr_free_drive: CCE's 0600ED88-0600EDA9
 * Gives it back. */
    .global cdr_free_drive
cdr_free_drive:
    mov.l .L_cdr_memory_0600EDF8, r3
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
