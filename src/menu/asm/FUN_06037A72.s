/* FUN_06037A72: CCE's 06037A72-06037B03
 * Nothing in the program leads here. */
    .global FUN_06037A72
    /* == Ultimate: save_ext_slct == */
FUN_06037A72:
    mov.l .L_DAT_060539D0_06037A7C, r4
    mov.l .L_pool_06037A80, r0
    jmp @r0
    nop
    .balign 4
.L_DAT_060539D0_06037A7C:
    .4byte DAT_060539D0
.L_pool_06037A80:
    .4byte main_ext_unpack  /* ext_unpack */
.L_FUN_06036700_06037AC4:
    .4byte FUN_06036700
.L_FUN_060367C4_06037AC8:
    .4byte FUN_060367C4
.L_FUN_06036756_06037ACC:
    .4byte FUN_06036756
.L_pool_06037AD0:
    .4byte 0x00210F00
.L_pool_06037AD4:
    .4byte 0x00213F00
.L_pool_06037AD8:
    .4byte 0x00216F00
.L_pool_06037ADC:
    .4byte 0x00219F00
.L_pool_06037AE0:
    .4byte 0x0021CF00
.L_FUN_0603685E_06037AE4:
    .4byte FUN_0603685E
.L_FUN_06036820_06037AE8:
    .4byte FUN_06036820
