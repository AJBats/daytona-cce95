/* FUN_060372FA: CCE's 060372FA-06037333
 * Nothing in the program leads here. */
    .global FUN_060372FA
FUN_060372FA:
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
.L_wpool_06037310:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_pool_06037314:
    .4byte 0x20100063
.L_pool_06037318:
    .4byte 0x20100001
.L_pool_0603731C:
    .4byte 0x20100003
.L_pool_06037320:
    .4byte 0x20100005
.L_pool_06037324:
    .4byte 0x2010001F
.L_pool_06037328:
    .4byte 0x20100023
.L_DAT_0605712C_0603732C:
    .4byte DAT_0605712C
.L_pool_06037330:
    .4byte 0x20100027
