/* FUN_060073F4: CCE's 060073F4-0600742F */
    .global FUN_060073F4
FUN_060073F4:
    mov.l .L_pool_06007424, r5
    mov #0x1, r4
.L_060073F8:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_060073F8
    mov #0x2, r2
    mov.l .L_pool_06007428, r3
    mov.b r4, @r5
    mov.b r2, @r3
.L_0600740A:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_0600740A
    rts
    nop
.L_wpool_06007416:
    .2byte 0x00F0
.L_wpool_06007418:
    .2byte 0xFEE2
.L_wpool_0600741A:
    .2byte 0xFE60
.L_wpool_0600741C:
    .2byte 0xFE10
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600574C_06007420:
    .4byte FUN_0600574C
.L_pool_06007424:
    .4byte 0x20100063
.L_pool_06007428:
    .4byte 0x2010001F
.L_FUN_06007498_0600742C:
    .4byte FUN_06007498
