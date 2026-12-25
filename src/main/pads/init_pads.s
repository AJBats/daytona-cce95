/* init_pads: CCE's 060062F4-060063FB
 * Clears the pad records and starts reading the pads. */
    .global init_pads
init_pads:
    mov.l r14, @-r15
    mov #0x2, r1
    mov.w .L_wpool_060063BE, r5
    mov #0x0, r14
    mov.l .L_pads_060063C4, r6
    mov r14, r7
    sts.l pr, @-r15
.L_06006302:
    mov r6, r4
    mov.w r14, @r6
    mov r14, r0
    mov.w r0, @(2, r4)
    add #0xC, r6
    mov.w r0, @(4, r4)
    add #0x2, r7
    mov.w r0, @(6, r4)
    extu.b r7, r3
    mov r5, r0
    cmp/ge r1, r3
    mov.b r0, @(8, r4)
    mov.b r0, @(9, r4)
    mov r14, r0
    mov.b r0, @(10, r4)
    mov.b r0, @(11, r4)
    mov r6, r4
    mov.w r0, @r6
    mov.w r0, @(2, r4)
    mov.w r0, @(4, r4)
    mov.w r0, @(6, r4)
    mov r5, r0
    mov.b r0, @(8, r4)
    mov.b r0, @(9, r4)
    mov r14, r0
    mov.b r0, @(10, r4)
    mov.b r0, @(11, r4)
    bf/s .L_06006302
    add #0xC, r6
    mov.l .L_wait_vblank_out_060063C8, r3
    jsr @r3
    nop
    mov #0x0, r7
    mov.l .L_pad_port_init_060063CC, r2
    mov r14, r6
    mov.l r14, @-r15
    mov r7, r5
    jsr @r2
    mov r14, r4
    mov.l .L_wait_and_mask_all_060063D0, r3
    jsr @r3
    add #0x4, r15
    mov.l .L_console_info_found_060063D4, r5
    mov.l .L_console_time_read_060063D8, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_06006364
    bra .L_06006366
    mov #0x0, r2
.L_06006364:
    mov.l .L_smpc_console_info_060063DC, r2
.L_06006366:
    mov.l r2, @r5
    mov.l .L_console_settings_060063E0, r4
    mov.l @(4, r2), r3
    mov.l .L_console_sound_setting_060063E4, r5
    mov.l r3, @r4
    mov.w .L_wpool_060063C0, r3
    mov.l @r4, r2
    tst r3, r2
    bt/s .L_06006380
    mov #0x0, r3
    mov #0x1, r1
    bra .L_06006382
    mov.b r1, @r5
.L_06006380:
    mov.b r14, @r5
.L_06006382:
    mov #0x6, r6
    mov.l .L_pad_port_init_060063CC, r2
    mov #0xC, r5
    mov.l r3, @-r15
    mov.l .L_pad_port_buffer_060063E8, r7
    jsr @r2
    mov #0x2, r4
    mov.l .L_wait_vblank_in_060063EC, r3
    jsr @r3
    add #0x4, r15
    mov.l .L_wait_vblank_out_060063C8, r2
    jsr @r2
    nop
    bsr read_pads
    nop
    mov.l .L_pads_off_060063F0, r4
    mov #0x0, r3
    mov.l .L_no_pads_reported_060063F8, r2
    mov.b @r4, r0
    mov.l .L_pad_repeat_delays_060063F4, r5
    or #0x1, r0
    mov.b r0, @r4
    mov #0xA, r4
    mov.b r4, @r5
    mov r4, r0
    mov.b r0, @(1, r5)
    mov.b r3, @r2
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_060063BE:
    .2byte 0x0080
.L_wpool_060063C0:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_pads_060063C4:
    .4byte pads
.L_wait_vblank_out_060063C8:
    .4byte wait_vblank_out
.L_pad_port_init_060063CC:
    .4byte pad_port_init
.L_wait_and_mask_all_060063D0:
    .4byte wait_and_mask_all
.L_console_info_found_060063D4:
    .4byte console_info_found
.L_console_time_read_060063D8:
    .4byte console_time_read
.L_smpc_console_info_060063DC:
    .4byte smpc_console_info
.L_console_settings_060063E0:
    .4byte console_settings
.L_console_sound_setting_060063E4:
    .4byte console_sound_setting
.L_pad_port_buffer_060063E8:
    .4byte pad_port_buffer
.L_wait_vblank_in_060063EC:
    .4byte wait_vblank_in
.L_pads_off_060063F0:
    .4byte pads_off
.L_pad_repeat_delays_060063F4:
    .4byte pad_repeat_delays
.L_no_pads_reported_060063F8:
    .4byte no_pads_reported
