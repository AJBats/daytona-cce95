/* FUN_06038B6C: CCE's 06038B6C-06038BA5
 * Nothing in the program leads here. */
    .global FUN_06038B6C
FUN_06038B6C:
    sts.l pr, @-r15
    bsr FUN_06038B4A
    nop
    mov.l .L_pool_06038B88, r0
    cmp/gt r4, r0
    bt .L_06038B7A
    mov r0, r4
.L_06038B7A:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_FUN_06038A62_06038B80:
    .4byte FUN_06038A62
.L_FUN_060395AE_06038B84:
    .4byte FUN_060395AE
.L_pool_06038B88:
    .4byte 0x013FE000
.L_pool_06038B8C:
    .4byte 0x55555555
    .balign 4
DAT_06038B90:
    .2byte .L_06038AB8 - .L_base_06038AB6
    .2byte .L_06038AC4 - .L_base_06038AB6
    .2byte FUN_06038ADC - .L_base_06038AB6
    .2byte .L_06038AF0 - .L_base_06038AB6
    .2byte FUN_06038B0A - .L_base_06038AB6
    .2byte 0x0009
    .balign 4
DAT_06038B9C:
    .2byte .L_06038B30 - .L_base_06038B30
    .2byte .L_06038B3C - .L_base_06038B30
    .2byte FUN_06038B4A - .L_base_06038B30
    .2byte .L_06038B58 - .L_base_06038B30
    .2byte FUN_06038B6C - .L_base_06038B30
