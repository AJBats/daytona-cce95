/* link_agree: CCE's 060374A4-06037589
 * Sends a value and waits for the other console's; 0 when both have it. With r4 = 3 it sends how
 * many secret cars are open, and both use the smaller (002FC221). */
    .global link_agree
link_agree:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060374D4, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_060374BC
    mov #0x0, r6
    bsr link_clear_pads
    mov r6, r14
    bra .L_06037580
    nop
.L_060374BC:
    mov.l .L_pool_060374D0, r14
    extu.b r4, r0
    mov.l .L_pool_060374EC, r7
    cmp/eq #0x3, r0
    mov.l .L_pool_06037514, r5
    bt .L_06037518
    bra .L_0603755C
    nop
    .balign 4
.L_link_checks_on_060374CC:
    .4byte link_checks_on
.L_pool_060374D0:
    .4byte SHARED_LINK_CARS_OPEN
.L_pool_060374D4:
    .4byte main_xband_on
.L_pool_060374D8:
    .4byte SHARED_LINK_PLAYER
.L_pool_060374DC:
    .4byte main_link_error
.L_pool_060374E0:
    .4byte main_link_on
.L_pool_060374E4:
    .4byte 0x00008000
.L_pool_060374E8:
    .4byte main_xband_records + 0x10
.L_pool_060374EC:
    .4byte main_link_send_value
.L_pool_060374F0:
    .4byte main_link_state + 0x20000000
.L_pool_060374F4:
    .4byte main_link_init
.L_pool_060374F8:
    .4byte main_link_hello
.L_pool_060374FC:
    .4byte main_link_mode_on
.L_pool_06037500:
    .4byte main_soft_reset_on
.L_pool_06037504:
    .4byte 0x20100063
.L_pool_06037508:
    .4byte 0x2010001F
.L_pool_0603750C:
    .4byte main_link_reset_input
.L_pool_06037510:
    .4byte main_link_clear
.L_pool_06037514:
    .4byte main_link_records
.L_06037518:
    mov.w .L_wpool_06037608, r13
    mov r5, r4
    mov.l .L_pool_0603760C, r1
    mov.b @r1, r2
    extu.b r2, r2
    or r13, r2
    mov.w r2, @r7
    mov.l .L_pool_06037610, r2
    mov.l @(16, r4), r0
    and r2, r0
    cmp/eq r13, r0
    bf/s .L_06037558
    mov r5, r7
    mov.l @(36, r5), r0
    and r0, r2
    cmp/eq r13, r2
    bf .L_06037558
    mov r7, r5
    mov.l @(16, r4), r0
    add #0x14, r5
    and #0xF, r0
    mov r0, r2
    mov.l @(16, r5), r0
    and #0xF, r0
    cmp/hi r0, r2
    bf .L_06037550
    bra .L_06037552
    mov.l @(16, r4), r0
.L_06037550:
    mov.l @(16, r5), r0
.L_06037552:
    and #0xF, r0
    bra .L_06037576
    mov.b r0, @r14
.L_06037558:
    bra .L_06037580
    mov #-0x1, r14
.L_0603755C:
    mov.w .L_wpool_0603760A, r2
    extu.b r4, r4
    or r2, r4
    mov.w r4, @r7
    mov.w @r7, r4
    extu.w r4, r4
    mov.l @(16, r5), r1
    cmp/eq r4, r1
    bf .L_0603757E
    mov.l @(36, r5), r1
    cmp/eq r4, r1
    bf .L_0603757E
    mov.b r6, @r14
.L_06037576:
    bsr link_clear_pads
    mov r6, r14
    bra .L_06037580
    nop
.L_0603757E:
    mov #-0x1, r14
.L_06037580:
    lds.l @r15+, pr
    mov r14, r0
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
