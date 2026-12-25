/* link_pads: CCE's 0602A108-0602A17F
 * Copies both consoles' pads from the link to PADS. */
    .global link_pads
link_pads:
    mov.l .L_pool_0602A140, r3
    mov #0x0, r7
    mov.l .L_pool_0602A130, r2
    mov.w r7, @r3
    mov.b @r2, r0
    tst r0, r0
    bt .L_0602A144
    mov.l .L_pool_0602A12C, r4
    bra .L_0602A146
    nop
.L_wpool_0602A11C:
    .2byte 0x2000
.L_wpool_0602A11E:
    .2byte 0x1000
    .balign 4
.L_pool_0602A120:
    .4byte SHARED_CARS_OPEN
.L_pool_0602A124:
    .4byte 0x0000F000
.L_pool_0602A128:
    .4byte main_xband_repeat_counters
.L_pool_0602A12C:
    .4byte main_xband_records
.L_pool_0602A130:
    .4byte main_xband_on
.L_pool_0602A134:
    .4byte XBAND_IS_SECOND
.L_pool_0602A138:
    .4byte main_link_state + 0x20000000
.L_pool_0602A13C:
    .4byte SHARED_LINK_PLAYER
.L_pool_0602A140:
    .4byte main_link_send_value
.L_0602A144:
    mov.l .L_pool_0602A178, r4
.L_0602A146:
    mov r7, r6
    mov.l .L_pool_0602A17C, r5
    mov #0x2, r7
.L_0602A14C:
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
    bf/s .L_0602A14C
    add #0xC, r5
    rts
    nop
    .balign 4
.L_pool_0602A178:
    .4byte main_link_records
.L_pool_0602A17C:
    .4byte main_pads
