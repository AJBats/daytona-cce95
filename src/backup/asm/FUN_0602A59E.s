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
    .4byte 0x20100063
.L_pool_0602A5BC:
    .4byte 0x20100001
.L_pool_0602A5C0:
    .4byte 0x20100003
.L_pool_0602A5C4:
    .4byte 0x20100005
.L_pool_0602A5C8:
    .4byte 0x2010001F
.L_pool_0602A5CC:
    .4byte 0x20100023
.L_DAT_0603A6B0_0602A5D0:
    .4byte DAT_0603A6B0
.L_pool_0602A5D4:
    .4byte 0x20100027
