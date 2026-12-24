/* FUN_0602D5E8: CCE's 0602D5E8-0602D5FF
 * Nothing in the program leads here. */
    .global FUN_0602D5E8
FUN_0602D5E8:
    mov.l .L_DAT_0603E334_0602D5F8, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0602D5F4
    mov.l .L_DAT_0603E734_0602D5FC, r4
.L_0602D5F4:
    rts
    nop
    .balign 4
.L_DAT_0603E334_0602D5F8:
    .4byte DAT_0603E334
.L_DAT_0603E734_0602D5FC:
    .4byte DAT_0603E734
