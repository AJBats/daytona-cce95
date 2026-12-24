/* FUN_06010354: CCE's 06010354-06010373 */
    .global FUN_06010354
FUN_06010354:
    shll2 r4
    shll2 r4
    add #-0x74, r4
    mov #0x2, r0
    mov.l @r4, r4
    rts
    and r4, r0
.L_wpool_06010362:
    .2byte 0xCFFF
.L_wpool_06010364:
    .2byte 0xF3FF
.L_wpool_06010366:
    .2byte 0xFDFF
.L_wpool_06010368:
    .2byte 0x0080
.L_wpool_0601036A:
    .2byte 0x0200
.L_wpool_0601036C:
    .2byte 0x0100
.L_wpool_0601036E:
    .2byte 0xFE71
    .balign 4
.L_pool_06010370:
    .4byte 0xFFFF3FFF
