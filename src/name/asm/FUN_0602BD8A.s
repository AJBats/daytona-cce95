/* FUN_0602BD8A: CCE's 0602BD8A-0602BDC3
 * Nothing in the program leads here. */
    .global FUN_0602BD8A
FUN_0602BD8A:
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
.L_wpool_0602BDA0:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_pool_0602BDA4:
    .4byte 0x20100063
.L_pool_0602BDA8:
    .4byte 0x20100001
.L_pool_0602BDAC:
    .4byte 0x20100003
.L_pool_0602BDB0:
    .4byte 0x20100005
.L_pool_0602BDB4:
    .4byte 0x2010001F
.L_pool_0602BDB8:
    .4byte 0x20100023
.L_DAT_0603FFD8_0602BDBC:
    .4byte DAT_0603FFD8
.L_pool_0602BDC0:
    .4byte 0x20100027
