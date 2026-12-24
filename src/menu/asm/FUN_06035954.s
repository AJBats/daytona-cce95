/* FUN_06035954: CCE's 06035954-06035997
 * Nothing in the program leads here. */
    .global FUN_06035954
FUN_06035954:
    sts.l pr, @-r15
    mov.l .L_save_device_status_06035988, r3
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bf .L_06035966
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_06035966:
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
    .2byte 0xFFFF
    .balign 4
.L_DAT_060539D4_06035970:
    .4byte DAT_060539D4
.L_DAT_06041880_06035974:
    .4byte DAT_06041880
.L_DAT_06056A44_06035978:
    .4byte DAT_06056A44
.L_FUN_06057B70_0603597C:
    .4byte FUN_06057B70
.L_DAT_060539B3_06035980:
    .4byte DAT_060539B3
.L_DAT_06056A20_06035984:
    .4byte DAT_06056A20
.L_save_device_status_06035988:
    .4byte save_device_status
.L_pool_0603598C:
    .4byte 0x20100063
.L_pool_06035990:
    .4byte 0x2010001F
.L_FUN_06057ADE_06035994:
    .4byte FUN_06057ADE
