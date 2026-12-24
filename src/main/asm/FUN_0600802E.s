/* FUN_0600802E: CCE's 0600802E-06008097 */
    .global FUN_0600802E
FUN_0600802E:
    mov.l .L_DAT_0601362C_06008080, r1
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06008058
    mov.l .L_DAT_06013370_06008084, r2
    mov #0x2, r4
    mov.w .L_wpool_0600805C, r3
    mov.w r4, @r2
    mov.l .L_DAT_060133FA_06008088, r0
    mov.w r3, @r0
    mov.l .L_DAT_0601336C_0600808C, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_06008052
    mov.l .L_FUN_060196EE_06008090, r1
    jmp @r1
    nop
.L_06008052:
    mov.l .L_FUN_06007EC0_06008094, r2
    jmp @r2
    nop
.L_06008058:
    rts
    nop
.L_wpool_0600805C:
    .2byte 0xFDA0
    .2byte 0xFFFF
    .balign 4
.L_pool_06008060:
    .4byte 0x06002FC8
.L_DAT_06013374_06008064:
    .4byte DAT_06013374
.L_pool_06008068:
    .4byte 0x06002FBC
.L_pool_0600806C:
    .4byte 0x06002FF8
.L_pool_06008070:
    .4byte 0x20100063
.L_pool_06008074:
    .4byte 0x2010001F
.L_FUN_06009738_06008078:
    .4byte FUN_06009738
.L_pool_0600807C:
    .4byte 0x06002FF4
.L_DAT_0601362C_06008080:
    .4byte DAT_0601362C
.L_DAT_06013370_06008084:
    .4byte DAT_06013370
.L_DAT_060133FA_06008088:
    .4byte DAT_060133FA
.L_DAT_0601336C_0600808C:
    .4byte DAT_0601336C
.L_FUN_060196EE_06008090:
    .4byte FUN_060196EE
.L_FUN_06007EC0_06008094:
    .4byte FUN_06007EC0
