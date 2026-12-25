/* unused_link_agree: CCE's 060350D0-060351B5
 * Sends a value and waits for the other console's; 0 when both have it. With r4 = 3 it sends how
 * many secret cars are open, and both use the smaller (002FC221). */
    .global unused_link_agree
unused_link_agree:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06035100, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_060350E8
    mov #0x0, r6
    bsr unused_link_clear_pads
    mov r6, r14
    bra .L_060351AC
    nop
.L_060350E8:
    mov.l .L_pool_060350FC, r14
    extu.b r4, r0
    mov.l .L_pool_06035118, r7
    cmp/eq #0x3, r0
    mov.l .L_pool_06035140, r5
    bt .L_06035144
    bra .L_06035188
    nop
    .balign 4
.L_link_checks_on_060350F8:
    .4byte link_checks_on
.L_pool_060350FC:
    .4byte SHARED_LINK_CARS_OPEN
.L_pool_06035100:
    .4byte main_xband_on
.L_pool_06035104:
    .4byte SHARED_LINK_PLAYER
.L_pool_06035108:
    .4byte main_link_error
.L_pool_0603510C:
    .4byte main_link_on
.L_pool_06035110:
    .4byte 0x00008000
.L_pool_06035114:
    .4byte main_xband_records + 0x10
.L_pool_06035118:
    .4byte main_link_send_value
.L_pool_0603511C:
    .4byte main_link_state + 0x20000000
.L_pool_06035120:
    .4byte main_link_init
.L_pool_06035124:
    .4byte main_link_hello
.L_pool_06035128:
    .4byte main_link_mode_on
.L_pool_0603512C:
    .4byte main_soft_reset_on
.L_pool_06035130:
    .4byte 0x20100063
.L_pool_06035134:
    .4byte 0x2010001F
.L_pool_06035138:
    .4byte main_link_reset_input
.L_pool_0603513C:
    .4byte main_link_clear
.L_pool_06035140:
    .4byte main_link_records
.L_06035144:
    mov.w .L_wpool_06035234, r13
    mov r5, r4
    mov.l .L_pool_06035238, r1
    mov.b @r1, r2
    extu.b r2, r2
    or r13, r2
    mov.w r2, @r7
    mov.l .L_pool_0603523C, r2
    mov.l @(16, r4), r0
    and r2, r0
    cmp/eq r13, r0
    bf/s .L_06035184
    mov r5, r7
    mov.l @(36, r5), r0
    and r0, r2
    cmp/eq r13, r2
    bf .L_06035184
    mov r7, r5
    mov.l @(16, r4), r0
    add #0x14, r5
    and #0xF, r0
    mov r0, r2
    mov.l @(16, r5), r0
    and #0xF, r0
    cmp/hi r0, r2
    bf .L_0603517C
    bra .L_0603517E
    mov.l @(16, r4), r0
.L_0603517C:
    mov.l @(16, r5), r0
.L_0603517E:
    and #0xF, r0
    bra .L_060351A2
    mov.b r0, @r14
.L_06035184:
    bra .L_060351AC
    mov #-0x1, r14
.L_06035188:
    mov.w .L_wpool_06035236, r2
    extu.b r4, r4
    or r2, r4
    mov.w r4, @r7
    mov.w @r7, r4
    extu.w r4, r4
    mov.l @(16, r5), r1
    cmp/eq r4, r1
    bf .L_060351AA
    mov.l @(36, r5), r1
    cmp/eq r4, r1
    bf .L_060351AA
    mov.b r6, @r14
.L_060351A2:
    bsr unused_link_clear_pads
    mov r6, r14
    bra .L_060351AC
    nop
.L_060351AA:
    mov #-0x1, r14
.L_060351AC:
    lds.l @r15+, pr
    mov r14, r0
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
