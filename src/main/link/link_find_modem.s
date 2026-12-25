/* link_find_modem: CCE's 060194E0-060195C7
 * At the start: asks whether the modem is there with a game set up on it, and if so turns the link
 * on. */
    .global link_find_modem
link_find_modem:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06019590, r3
    mov.l @r3, r0
    jsr @r0
    mov #0x0, r14
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_0601954A
    mov #0x1, r13
    mov.l .L_xband_on_06019594, r3
    mov r13, r5
    mov.l .L_link_on_06019598, r2
    mov.b r13, @r3
    mov.b r13, @r2
    mov.l .L_link_mode_on_0601959C, r1
    mov.l .L_pool_060195A0, r0
    mov.b r13, @r1
    mov.l @r0, r3
    jsr @r3
    mov #0x8, r4
    exts.w r0, r4
    tst r4, r4
    bt .L_0601951A
    mov.l .L_xband_leave_060195A4, r3
    jsr @r3
    nop
.L_0601951A:
    mov.l .L_pool_060195A8, r3
    mov.l @r3, r2
    jsr @r2
    nop
    tst r0, r0
    mov.l .L_link_player_060195AC, r3
    movt r0
    mov.l .L_pool_060195B0, r4
    mov.b r0, @r3
.L_0601952C:
    mov.b @r4, r3
    extu.b r3, r3
    and r13, r3
    cmp/eq r13, r3
    bt .L_0601952C
    mov #0x1A, r3
    mov.l .L_pool_060195B4, r2
    mov.b r13, @r4
    mov.b r3, @r2
.L_0601953E:
    mov.b @r4, r0
    extu.b r0, r0
    tst r13, r0
    bf .L_0601953E
    bra .L_06019552
    nop
.L_0601954A:
    mov.l .L_xband_on_06019594, r2
    mov.l .L_link_on_06019598, r3
    mov.b r14, @r2
    mov.b r14, @r3
.L_06019552:
    mov r14, r13
    mov.l .L_xband_repeat_counters_060195C0, r7
    mov #0x2, r11
    mov.l .L_link_error_060195B8, r2
    mov #0xD, r1
    mov.l .L_link_send_value_060195BC, r3
    mov.w r14, @r2
    mov.w r14, @r3
    mov.l .L_xband_records_060195C4, r6
.L_06019564:
    mov r14, r0
    mov r0, r5
    mov.w r0, @(6, r6)
    mov r7, r4
.L_0601956C:
    mov.b r14, @r4
    add #0x1, r5
    extu.b r5, r3
    cmp/ge r1, r3
    bf/s .L_0601956C
    add #0x1, r4
    add #0x1, r13
    add #0xD, r7
    extu.b r13, r3
    cmp/ge r11, r3
    bf/s .L_06019564
    add #0x14, r6
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_06019590:
    .4byte XBAND_FIND
.L_xband_on_06019594:
    .4byte xband_on
.L_link_on_06019598:
    .4byte link_on
.L_link_mode_on_0601959C:
    .4byte link_mode_on
.L_pool_060195A0:
    .4byte XBAND_START
.L_xband_leave_060195A4:
    .4byte xband_leave
.L_pool_060195A8:
    .4byte XBAND_IS_SECOND
.L_link_player_060195AC:
    .4byte link_player
.L_pool_060195B0:
    .4byte SMPC_SF
.L_pool_060195B4:
    .4byte SMPC_COMREG
.L_link_error_060195B8:
    .4byte link_error
.L_link_send_value_060195BC:
    .4byte link_send_value
.L_xband_repeat_counters_060195C0:
    .4byte xband_repeat_counters
.L_xband_records_060195C4:
    .4byte xband_records
