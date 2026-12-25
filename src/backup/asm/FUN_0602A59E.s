/* FUN_0602A59E: CCE's 0602A59E-0602A5D7
 * Nothing in the program leads here. */
    .global FUN_0602A59E
FUN_0602A59E:
    extu.b r4, r0
    shlr2 r0
    shlr2 r0
    mov r0, r3
    shll2 r0
    add r3, r0
    shll r0
    mov #0xF, r2
    and r4, r2
    rts
    add r2, r0
.L_wpool_0602A5B4:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_pool_0602A5B8:
    .4byte SMPC_SF
.L_pool_0602A5BC:
    .4byte SMPC_IREG0
.L_pool_0602A5C0:
    .4byte SMPC_IREG1
.L_pool_0602A5C4:
    .4byte SMPC_IREG2
.L_pool_0602A5C8:
    .4byte SMPC_COMREG
.L_pool_0602A5CC:
    .4byte SMPC_OREG1
.L_clock_now_0602A5D0:
    .4byte clock_now
.L_pool_0602A5D4:
    .4byte SMPC_OREG3
