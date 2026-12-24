/* FUN_06033380: CCE's 06033380-06033397
 * Nothing in the program leads here. */
    .global FUN_06033380
FUN_06033380:
    mov.l .L_DAT_06040020_06033390, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0603338C
    mov.l .L_DAT_06040420_06033394, r4
.L_0603338C:
    rts
    nop
    .balign 4
.L_DAT_06040020_06033390:
    .4byte DAT_06040020
.L_DAT_06040420_06033394:
    .4byte DAT_06040420
