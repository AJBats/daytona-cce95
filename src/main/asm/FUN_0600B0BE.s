/* FUN_0600B0BE: CCE's 0600B0BE-0600B107
 * Nothing in the program leads here. */
    .global FUN_0600B0BE
FUN_0600B0BE:
    mov.l .L_pool_0600B100, r1
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    movt r0
    cmp/eq #0x1, r0
    bf .L_0600B0D4
    mov.l .L_pool_0600B104, r3
    mov.b @r3, r2
    extu.b r2, r2
    add r2, r4
.L_0600B0D4:
    rts
    mov r4, r0
.L_wpool_0600B0D8:
    .2byte 0x0800
.L_wpool_0600B0DA:
    .2byte 0x00A8
.L_wpool_0600B0DC:
    .2byte 0x00B8
    .2byte 0xFFFF
    .balign 4
.L_pool_0600B0E0:
    .4byte 0x000FFFFF
.L_FUN_0600DC18_0600B0E4:
    .4byte FUN_0600DC18
.L_FUN_0600D3CA_0600B0E8:
    .4byte FUN_0600D3CA
.L_FUN_0600DC24_0600B0EC:
    .4byte FUN_0600DC24
.L_FUN_0600E8A8_0600B0F0:
    .4byte FUN_0600E8A8
.L_FUN_0600E0AC_0600B0F4:
    .4byte FUN_0600E0AC
.L_DAT_06013620_0600B0F8:
    .4byte DAT_06013620
.L_FUN_06008E88_0600B0FC:
    .4byte FUN_06008E88
.L_pool_0600B100:
    .4byte 0x06000CCC
.L_pool_0600B104:
    .4byte 0x06000CCD
