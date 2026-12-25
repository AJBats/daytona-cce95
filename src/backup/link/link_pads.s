/* link_pads: CCE's 06035220-06035297
 * Copies both consoles' pads from the link to PADS. */
    .global link_pads
link_pads:
    mov.l .L_pool_06035258, r3
    mov #0x0, r7
    mov.l .L_pool_06035248, r2
    mov.w r7, @r3
    mov.b @r2, r0
    tst r0, r0
    bt .L_0603525C
    mov.l .L_pool_06035244, r4
    bra .L_0603525E
    nop
.L_wpool_06035234:
    .2byte 0x2000
.L_wpool_06035236:
    .2byte 0x1000
    .balign 4
.L_pool_06035238:
    .4byte SHARED_CARS_OPEN
.L_pool_0603523C:
    .4byte 0x0000F000
.L_pool_06035240:
    .4byte main_xband_repeat_counters
.L_pool_06035244:
    .4byte main_xband_records
.L_pool_06035248:
    .4byte main_xband_on
.L_pool_0603524C:
    .4byte XBAND_IS_SECOND
.L_pool_06035250:
    .4byte main_link_state + 0x20000000
.L_pool_06035254:
    .4byte SHARED_LINK_PLAYER
.L_pool_06035258:
    .4byte main_link_send_value
.L_0603525C:
    mov.l .L_pool_06035290, r4
.L_0603525E:
    mov r7, r6
    mov.l .L_pool_06035294, r5
    mov #0x2, r7
.L_06035264:
    mov.w @r4, r3
    add #0x1, r6
    mov.w r3, @r5
    extu.w r6, r3
    mov.w @(2, r4), r0
    cmp/ge r7, r3
    mov.w r0, @(2, r5)
    mov.w @(4, r4), r0
    mov.w r0, @(4, r5)
    mov.b @(8, r4), r0
    mov.b r0, @(8, r5)
    mov.b @(9, r4), r0
    mov.b r0, @(9, r5)
    mov.b @(10, r4), r0
    mov.b r0, @(10, r5)
    mov.b @(11, r4), r0
    mov.b r0, @(11, r5)
    add #0x14, r4
    bf/s .L_06035264
    add #0xC, r5
    rts
    nop
    .balign 4
.L_pool_06035290:
    .4byte main_link_records
.L_pool_06035294:
    .4byte main_pads
