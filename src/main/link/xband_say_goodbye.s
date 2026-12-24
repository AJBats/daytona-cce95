/* xband_say_goodbye: CCE's 060196EE-06019787
 * Sends FFFF by the modem until both sides have it. */
    .global xband_say_goodbye
xband_say_goodbye:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0601977C, r14
    mov.l .L_link_send_value_06019754, r3
    mov.l .L_link_player_06019778, r11
    mov.l .L_xband_records_06019774, r12
    mov.l .L_wait_frame_06019780, r13
    bra .L_0601970E
    mov.w r14, @r3
.L_06019706:
    jsr @r13
    nop
    bsr xband_step
    nop
.L_0601970E:
    mov.b @r11, r2
    mov r2, r3
    shll2 r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r12, r2
    mov.l @(16, r2), r1
    cmp/eq r14, r1
    bt .L_0601972E
    mov.l .L_DAT_060133B2_06019784, r3
    mov.l .L_pool_0601977C, r1
    mov.w @r3, r2
    extu.w r2, r2
    cmp/eq r1, r2
    bf .L_06019706
.L_0601972E:
    mov #0x0, r3
    mov.l .L_link_on_06019740, r2
    mov.b r3, @r2
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_link_on_06019740:
    .4byte link_on
.L_vblank_routines_on_06019744:
    .4byte vblank_routines_on
.L_DAT_060072C4_06019748:
    .4byte DAT_060072C4
.L_DAT_060133AC_0601974C:
    .4byte DAT_060133AC
.L_pad_types_06019750:
    .4byte pad_types
.L_link_send_value_06019754:
    .4byte link_send_value
.L_DAT_0601339C_06019758:
    .4byte DAT_0601339C
.L_pool_0601975C:
    .4byte 0x06002F9C
.L_link_error_06019760:
    .4byte link_error
.L_xband_error_06019764:
    .4byte xband_error
.L_xband_repeat_counters_06019768:
    .4byte xband_repeat_counters
.L_pad_repeat_delays_0601976C:
    .4byte pad_repeat_delays
.L_pad_pressed_and_repeat_06019770:
    .4byte pad_pressed_and_repeat
.L_xband_records_06019774:
    .4byte xband_records
.L_link_player_06019778:
    .4byte link_player
.L_pool_0601977C:
    .4byte 0x0000FFFF
.L_wait_frame_06019780:
    .4byte wait_frame
.L_DAT_060133B2_06019784:
    .4byte DAT_060133B2
