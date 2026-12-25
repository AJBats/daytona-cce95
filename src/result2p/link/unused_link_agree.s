/* unused_link_agree: CCE's 06029FB8-0602A09D
 * Sends a value and waits for the other console's; 0 when both have it. With r4 = 3 it sends how
 * many secret cars are open, and both use the smaller (002FC221). */
    .global unused_link_agree
unused_link_agree:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06029FE8, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_06029FD0
    mov #0x0, r6
    bsr unused_link_clear_pads
    mov r6, r14
    bra .L_0602A094
    nop
.L_06029FD0:
    mov.l .L_pool_06029FE4, r14
    extu.b r4, r0
    mov.l .L_pool_0602A000, r7
    cmp/eq #0x3, r0
    mov.l .L_pool_0602A028, r5
    bt .L_0602A02C
    bra .L_0602A070
    nop
    .balign 4
.L_pool_06029FE0:
    .4byte program_end + 0x94
.L_pool_06029FE4:
    .4byte SHARED_LINK_CARS_OPEN
.L_pool_06029FE8:
    .4byte main_xband_on
.L_pool_06029FEC:
    .4byte SHARED_LINK_PLAYER
.L_pool_06029FF0:
    .4byte main_link_error
.L_pool_06029FF4:
    .4byte main_link_on
.L_pool_06029FF8:
    .4byte 0x00008000
.L_pool_06029FFC:
    .4byte main_xband_records + 0x10
.L_pool_0602A000:
    .4byte main_link_send_value
.L_pool_0602A004:
    .4byte main_link_state + 0x20000000
.L_pool_0602A008:
    .4byte main_link_init
.L_pool_0602A00C:
    .4byte main_link_hello
.L_pool_0602A010:
    .4byte main_link_mode_on
.L_pool_0602A014:
    .4byte main_soft_reset_on
.L_pool_0602A018:
    .4byte 0x20100063
.L_pool_0602A01C:
    .4byte 0x2010001F
.L_pool_0602A020:
    .4byte main_link_reset_input
.L_pool_0602A024:
    .4byte main_link_clear
.L_pool_0602A028:
    .4byte main_link_records
.L_0602A02C:
    mov.w .L_wpool_0602A11C, r13
    mov r5, r4
    mov.l .L_pool_0602A120, r1
    mov.b @r1, r2
    extu.b r2, r2
    or r13, r2
    mov.w r2, @r7
    mov.l .L_pool_0602A124, r2
    mov.l @(16, r4), r0
    and r2, r0
    cmp/eq r13, r0
    bf/s .L_0602A06C
    mov r5, r7
    mov.l @(36, r5), r0
    and r0, r2
    cmp/eq r13, r2
    bf .L_0602A06C
    mov r7, r5
    mov.l @(16, r4), r0
    add #0x14, r5
    and #0xF, r0
    mov r0, r2
    mov.l @(16, r5), r0
    and #0xF, r0
    cmp/hi r0, r2
    bf .L_0602A064
    bra .L_0602A066
    mov.l @(16, r4), r0
.L_0602A064:
    mov.l @(16, r5), r0
.L_0602A066:
    and #0xF, r0
    bra .L_0602A08A
    mov.b r0, @r14
.L_0602A06C:
    bra .L_0602A094
    mov #-0x1, r14
.L_0602A070:
    mov.w .L_wpool_0602A11E, r2
    extu.b r4, r4
    or r2, r4
    mov.w r4, @r7
    mov.w @r7, r4
    extu.w r4, r4
    mov.l @(16, r5), r1
    cmp/eq r4, r1
    bf .L_0602A092
    mov.l @(36, r5), r1
    cmp/eq r4, r1
    bf .L_0602A092
    mov.b r6, @r14
.L_0602A08A:
    bsr unused_link_clear_pads
    mov r6, r14
    bra .L_0602A094
    nop
.L_0602A092:
    mov #-0x1, r14
.L_0602A094:
    lds.l @r15+, pr
    mov r14, r0
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
