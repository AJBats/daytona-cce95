/* pad_port_interrupt: CCE's 0600BDDE-0600C38F
 * The SMPC's interrupt: takes its bytes apart into devices, over as many interrupts as it needs. */
    .global pad_port_interrupt
pad_port_interrupt:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pad_port_state_0600BEB0, r11
    mov.b @r11, r14
    extu.b r14, r0
    cmp/eq #0x4, r0
    bf/s .L_0600BDFE
    mov r0, r14
    bra .L_0600C34A
    nop
.L_0600BDFE:
    mov r14, r0
    cmp/eq #0x1, r0
    bt .L_0600BE0E
    tst r14, r14
    bt .L_0600BE0E
    mov r14, r0
    cmp/eq #0x3, r0
    bf .L_0600BE12
.L_0600BE0E:
    bra .L_0600BF0C
    mov #0x3, r2
.L_0600BE12:
    mov #0x0, r9
    mov.l .L_pool_0600BEB4, r12
    mov.l .L_pad_port_mode_0600BEB8, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0600BE2E
    mov #0x1, r13
    cmp/eq #0x1, r0
    bt .L_0600BF10
    cmp/eq #0x2, r0
    bt .L_0600BED4
    bra .L_0600C34A
    nop
.L_0600BE2E:
    mov.l .L_smpc_console_info_0600BEBC, r3
    mov.l .L_pool_0600BEC0, r0
    mov r3, r2
    mov.b @r0, r1
    mov.b r1, @r3
    mov.l .L_pool_0600BEC4, r3
    mov.b @r3, r0
    mov.l .L_smpc_console_info_0600BEBC, r1
    add #0x2, r3
    mov.b r0, @(1, r2)
    mov.b @r3, r0
    extu.b r0, r0
    shll8 r0
    add #0x2, r3
    mov.b @r3, r2
    extu.b r2, r2
    or r2, r0
    mov.w r0, @(2, r1)
    mov r1, r2
    mov.l .L_pool_0600BEC8, r0
    mov.b @r0, r3
    extu.b r3, r3
    shll16 r3
    shll8 r3
    add #0x2, r0
    mov.b @r0, r1
    add #0x2, r0
    extu.b r1, r1
    shll16 r1
    or r1, r3
    mov.b @r0, r1
    extu.b r1, r1
    shll8 r1
    or r1, r3
    add #0x2, r0
    mov.b @r0, r1
    extu.b r1, r1
    or r1, r3
    mov.l r3, @(4, r2)
    mov.l .L_smpc_console_info_0600BEBC, r1
    mov.l .L_pool_0600BECC, r3
    mov.l .L_console_time_read_0600BED0, r2
    mov.b @r3, r0
    mov.b r0, @(8, r1)
    /* == Ultimate: attract_random == */
    mov.b @(12, r3), r0  /* the clock's minute */
    mov.b r0, @(10, r1)
    mov.b @(14, r3), r0  /* and second */
    mov.b r0, @(11, r1)
    bra .L_0600C37E
    mov.b r13, @r2
    .2byte 0xFFFF
    .balign 4
.L_console_time_is_new_0600BE8C:
    .4byte console_time_is_new
.L_pad_port_swap_0600BE90:
    .4byte pad_port_swap
.L_console_time_is_in_0600BE94:
    .4byte console_time_is_in
.L_console_time_filling_0600BE98:
    .4byte console_time_filling
.L_console_time_ready_0600BE9C:
    .4byte console_time_ready
.L_pad_port_ports_swap_0600BEA0:
    .4byte pad_port_ports_swap
.L_pad_port_ports_ready_0600BEA4:
    .4byte pad_port_ports_ready
.L_pad_port_records_filling_0600BEA8:
    .4byte pad_port_records_filling
.L_pad_port_records_ready_0600BEAC:
    .4byte pad_port_records_ready
.L_pad_port_state_0600BEB0:
    .4byte pad_port_state
.L_pool_0600BEB4:
    .4byte SMPC_SR
.L_pad_port_mode_0600BEB8:
    .4byte pad_port_mode
.L_smpc_console_info_0600BEBC:
    .4byte smpc_console_info
.L_pool_0600BEC0:
    .4byte SMPC_OREG8
.L_pool_0600BEC4:
    .4byte SMPC_OREG9
.L_pool_0600BEC8:
    .4byte SMPC_OREG12
.L_pool_0600BECC:
    .4byte SMPC_OREG0
.L_console_time_read_0600BED0:
    .4byte console_time_read
.L_0600BED4:
    mov.l .L_console_time_is_in_0600BFCC, r7
    mov.b @r7, r3
    tst r3, r3
    bf .L_0600BF10
    mov.w .L_wpool_0600BFC6, r4
    mov.b @r12, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bf .L_0600BEEC
    bra .L_0600C346
    nop
.L_0600BEEC:
    mov.l .L_console_time_filling_0600BFD0, r6
    mov #0x7, r4
    mov r9, r5
.L_0600BEF2:
    mov r4, r2
    mov.l .L_pool_0600BFD4, r0
    sub r5, r2
    mov.l @r6, r3
    shll r2
    mov.b @(r0, r2), r1
    add r5, r3
    mov.b r1, @r3
    add #0x1, r5
    cmp/hs r4, r5
    bf .L_0600BEF2
    mov.b r13, @r7
    mov #0x2, r2
.L_0600BF0C:
    bra .L_0600C34A
    mov.b r2, @r11
.L_0600BF10:
    mov.w .L_wpool_0600BFC8, r4
    mov.b @r12, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bf .L_0600BF24
    mov.l .L_pad_port_interrupt_count_0600BFD8, r3
    mov.l @r3, r0
    tst r0, r0
    bt .L_0600BF40
.L_0600BF24:
    mov.b @r12, r2
    extu.b r2, r2
    mov.w .L_wpool_0600BFC6, r3
    and r4, r2
    cmp/eq r3, r2
    bt .L_0600BF34
    bra .L_0600C346
    nop
.L_0600BF34:
    mov.l .L_pad_port_interrupt_count_0600BFD8, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0600BF40
    bra .L_0600C346
    nop
.L_0600BF40:
    mov.b r9, @r11
    mov.l .L_pad_port_register_0600BFDC, r14
    mov.l .L_pool_0600BFD4, r3
    mov.l .L_pad_port_size_0600BFE0, r8
    mov.l .L_pad_port_devices_left_0600BFE4, r10
    bra .L_0600C334
    mov.l r3, @r14
.L_0600BF4E:
    mov.l @r10, r3
    cmp/pl r3
    bt .L_0600BFC0
    mov.l @r14, r0
    mov.b @r0, r0
    mov.l .L_pad_port_port_0600BFE8, r2
    extu.b r0, r0
    and #0xF, r0
    mov.l r0, @r10
    mov.l @r2, r3
    shll r3
    mov.l .L_pad_port_ports_filling_0600BFEC, r0
    mov.l @r0, r1
    mov.l @r14, r0
    add r1, r3
    mov.b @r0, r0
    and #0xF0, r0
    mov.b r0, @r3
    mov.l @r2, r3
    mov.l .L_pad_port_ports_filling_0600BFEC, r0
    shll r3
    mov.l @r0, r1
    add r1, r3
    mov.l @r14, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @(1, r3)
    mov.l .L_pad_port_interrupt_count_0600BFD8, r3
    mov.l @r3, r2
    add #0x1, r2
    mov.l r2, @r3
    mov.l @r10, r0
    tst r0, r0
    bt .L_0600BF98
    mov.l .L_pad_port_wants_kind_0600BFF0, r3
    bra .L_0600BFAC
    mov.b r13, @r3
.L_0600BF98:
    mov.l @r14, r4
    mov.b @r4, r4
    mov.w .L_wpool_0600BFCA, r3
    extu.b r4, r4
    cmp/eq r3, r4
    bt .L_0600BFAC
    mov.l .L_pad_port_device_count_0600BFF4, r0
    mov.l @r0, r1
    add #0x1, r1
    mov.l r1, @r0
.L_0600BFAC:
    mov.l @r14, r3
    add #0x2, r3
    bsr pad_port_check_end
    mov.l r3, @r14
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_0600BFC0
    bra .L_0600C34A
    nop
.L_0600BFC0:
    mov.l .L_pad_port_devices_left_was_0600BFF8, r3
    bra .L_0600C316
    mov.l r9, @r3
.L_wpool_0600BFC6:
    .2byte 0x0080
.L_wpool_0600BFC8:
    .2byte 0x00C0
.L_wpool_0600BFCA:
    .2byte 0x00FF
    .balign 4
.L_console_time_is_in_0600BFCC:
    .4byte console_time_is_in
.L_console_time_filling_0600BFD0:
    .4byte console_time_filling
.L_pool_0600BFD4:
    .4byte SMPC_OREG0
.L_pad_port_interrupt_count_0600BFD8:
    .4byte pad_port_interrupt_count
.L_pad_port_register_0600BFDC:
    .4byte pad_port_register
.L_pad_port_size_0600BFE0:
    .4byte pad_port_size
.L_pad_port_devices_left_0600BFE4:
    .4byte pad_port_devices_left
.L_pad_port_port_0600BFE8:
    .4byte pad_port_port
.L_pad_port_ports_filling_0600BFEC:
    .4byte pad_port_ports_filling
.L_pad_port_wants_kind_0600BFF0:
    .4byte pad_port_wants_kind
.L_pad_port_device_count_0600BFF4:
    .4byte pad_port_device_count
.L_pad_port_devices_left_was_0600BFF8:
    .4byte pad_port_devices_left_was
.L_0600BFFC:
    mov.l .L_pad_port_devices_left_was_0600C0A4, r0
    mov.l @r0, r1
    mov.l @r10, r2
    cmp/eq r1, r2
    bf .L_0600C00C
    mov #0x3, r3
    bra .L_0600C320
    mov.b r3, @r11
.L_0600C00C:
    mov.l @r10, r1
    mov.l .L_pad_port_devices_left_was_0600C0A4, r2
    mov.l .L_pad_port_wants_kind_0600C0A8, r3
    mov.l r1, @r2
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C0D4
    mov.l .L_pad_port_wants_kind_0600C0A8, r0
    mov.b r9, @r0
    mov.l @r14, r0
    mov.b @r0, r0
    mov.w .L_wpool_0600C09E, r2
    extu.b r0, r0
    and #0xF0, r0
    cmp/eq r2, r0
    bf .L_0600C064
    mov.l @r14, r0
    mov.b @r0, r4
    bsr pad_port_store_kind
    and r2, r4
    mov.l @r14, r0
    mov.b @r0, r0
    and #0xF, r0
    bsr pad_port_store_size
    mov r0, r4
    mov.l .L_pad_port_device_count_0600C0AC, r2
    mov.l @r2, r3
    add #0x1, r3
    mov.l r3, @r2
    bsr pad_port_check_count
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C058
    bra .L_0600C320
    nop
.L_0600C058:
    mov.l .L_pad_port_wants_kind_0600C0A8, r3
    mov.b r13, @r3
    mov.l @r10, r2
    add #-0x1, r2
    bra .L_0600C0C0
    mov.l r2, @r10
.L_0600C064:
    mov.l @r14, r0
    mov.b @r0, r0
    mov.w .L_wpool_0600C0A0, r1
    extu.b r0, r0
    and r2, r0
    cmp/eq r1, r0
    bf .L_0600C082
    mov.l @r14, r1
    mov.b @r1, r0
    extu.b r0, r0
    mov.w .L_wpool_0600C0A2, r1
    cmp/eq r1, r0
    bf .L_0600C082
    bra .L_0600C08A
    mov #0x20, r4
.L_0600C082:
    mov.l @r14, r0
    mov.b @r0, r0
    and #0xF0, r0
    mov r0, r4
.L_0600C08A:
    bsr pad_port_store_kind
    nop
    mov.l @r14, r0
    mov.b @r0, r0
    extu.b r0, r0
    tst #0xF, r0
    bf .L_0600C0B4
    mov.l .L_pad_port_wants_size_0600C0B0, r3
    bra .L_0600C0BC
    mov.b r13, @r3
.L_wpool_0600C09E:
    .2byte 0x00F0
.L_wpool_0600C0A0:
    .2byte 0x00E0
.L_wpool_0600C0A2:
    .2byte 0x00E3
    .balign 4
.L_pad_port_devices_left_was_0600C0A4:
    .4byte pad_port_devices_left_was
.L_pad_port_wants_kind_0600C0A8:
    .4byte pad_port_wants_kind
.L_pad_port_device_count_0600C0AC:
    .4byte pad_port_device_count
.L_pad_port_wants_size_0600C0B0:
    .4byte pad_port_wants_size
.L_0600C0B4:
    mov.l @r14, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @r8
.L_0600C0BC:
    mov.l .L_pad_port_wants_data_0600C2B4, r3
    mov.b r13, @r3
.L_0600C0C0:
    mov.l @r14, r2
    add #0x2, r2
    bsr pad_port_check_end
    mov.l r2, @r14
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_0600C0D4
    bra .L_0600C320
    nop
.L_0600C0D4:
    mov.l .L_pad_port_wants_size_0600C2B8, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C0FE
    mov.l .L_pad_port_wants_size_0600C2B8, r1
    mov.b r9, @r1
    mov.l @r14, r2
    mov.b @r2, r0
    mov.b r0, @r8
    mov.l @r14, r2
    add #0x2, r2
    mov.l r2, @r14
    bsr pad_port_check_end
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_0600C0FE
    bra .L_0600C320
    nop
.L_0600C0FE:
    mov.l .L_pad_port_wants_data_0600C2B4, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C1C8
    mov.l .L_pad_port_wants_data_0600C2B4, r1
    mov.b r9, @r1
    bsr pad_port_store_size
    mov.b @r8, r4
    mov.l .L_pad_port_max_bytes_0600C2BC, r3
    mov.b @r3, r4
    mov.b @r8, r2
    extu.b r4, r1
    extu.b r2, r2
    cmp/ge r1, r2
    bt .L_0600C126
    mov.b @r8, r1
    mov.l .L_pad_port_bytes_kept_0600C2C0, r2
    bra .L_0600C12A
    mov.b r1, @r2
.L_0600C126:
    mov.l .L_pad_port_bytes_kept_0600C2C0, r2
    mov.b r4, @r2
.L_0600C12A:
    mov.b @r8, r3
    mov.l .L_pad_port_bytes_kept_0600C2C0, r1
    mov.b @r1, r2
    cmp/hs r2, r3
    bf .L_0600C1C8
    mov.b @r8, r2
    extu.b r2, r2
    mov.l @r14, r3
    shll r2
    add r3, r2
    cmp/hi r12, r2
    bf .L_0600C1AC
    mov.l .L_pad_port_skips_rest_0600C2C4, r3
    mov.b r13, @r3
    mov.b @r1, r2
    mov.l @r14, r0
    extu.b r2, r2
    shll r2
    add r0, r2
    cmp/hi r12, r2
    bf .L_0600C182
    mov.l .L_pad_port_data_goes_on_0600C2C8, r0
    mov.b r13, @r0
    mov.l .L_pad_port_bytes_kept_0600C2C0, r1
    mov r12, r0
    mov.l .L_pad_port_bytes_left_0600C2CC, r3
    mov.b @r1, r2
    mov.b @r8, r1
    sub r2, r1
    mov.b r1, @r3
    mov.l @r14, r3
    sub r3, r0
    mov #0x0, r3
    cmp/gt r0, r3
    addc r3, r0
    shar r0
    sub r0, r2
    mov.l .L_pad_port_kept_left_0600C2D0, r0
    mov.b r2, @r0
    bsr pad_port_save_rest
    mov r12, r4
    mov #0x2, r2
    bra .L_0600C320
    mov.b r2, @r11
.L_0600C182:
    mov r12, r1
    mov.l .L_pad_port_data_whole_0600C2D4, r0
    mov #0x2, r3
    mov.b r13, @r0
    mov.l @r14, r2
    mov.l .L_pad_port_data_step_0600C2D8, r0
    sub r2, r1
    mov #0x0, r2
    cmp/gt r1, r2
    addc r2, r1
    shar r1
    mov.b @r8, r2
    sub r1, r2
    mov.l .L_pad_port_bytes_left_0600C2CC, r1
    mov.b r2, @r1
    mov.b r3, @r0
    mov.l @r14, r2
    mov.l .L_pad_port_data_from_0600C2DC, r3
    mov.l r2, @r3
    bra .L_0600C1C8
    mov.l r12, @r14
.L_0600C1AC:
    mov.l .L_pad_port_data_step_0600C2D8, r2
    mov #0x2, r3
    mov.b r3, @r2
    mov.l @r14, r0
    mov.l .L_pad_port_data_from_0600C2DC, r3
    mov.l r0, @r3
    mov.b @r8, r1
    extu.b r1, r1
    mov.l @r14, r0
    shll r1
    add r1, r0
    mov.l r0, @r14
    mov.l .L_pad_port_data_whole_0600C2D4, r1
    mov.b r13, @r1
.L_0600C1C8:
    mov.l .L_pad_port_data_goes_on_0600C2C8, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C236
    mov #0x20, r3
    mov.l .L_pad_port_data_goes_on_0600C2C8, r1
    mov.b r9, @r1
    mov.l .L_pad_port_kept_left_0600C2D0, r0
    mov.b @r0, r2
    extu.b r2, r2
    cmp/gt r3, r2
    bf .L_0600C1F0
    mov r12, r4
    mov.l .L_pad_port_data_goes_on_0600C2C8, r1
    mov.b r13, @r1
    mov.b @r0, r3
    add #-0x20, r3
    bra .L_0600C21A
    mov.b r3, @r0
.L_0600C1F0:
    mov.l .L_pad_port_data_whole_0600C2D4, r1
    mov.b r13, @r1
    mov.b @r0, r4
    extu.b r4, r4
    mov.l .L_pool_0600C2E0, r3
    shll r4
    mov.l .L_pad_port_kept_left_0600C2D0, r2
    add r3, r4
    bra .L_0600C21A
    mov.b r9, @r2
.L_0600C204:
    mov.l .L_pad_port_rest_end_0600C2E4, r3
    mov.l @r3, r1
    mov.l @r14, r2
    mov.b @r2, r0
    mov.b r0, @r1
    mov.l @r3, r2
    add #0x1, r2
    mov.l r2, @r3
    mov.l @r14, r1
    add #0x2, r1
    mov.l r1, @r14
.L_0600C21A:
    mov.l @r14, r3
    cmp/hs r4, r3
    bf .L_0600C204
    mov.l .L_pad_port_data_goes_on_0600C2C8, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C236
    bsr pad_port_check_end
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt .L_0600C320
.L_0600C236:
    mov.l .L_pad_port_data_whole_0600C2D4, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C278
    mov.l .L_pad_port_data_whole_0600C2D4, r1
    bsr pad_port_store_data
    mov.b r9, @r1
    mov.l .L_pad_port_device_count_0600C2E8, r3
    mov.l @r3, r2
    add #0x1, r2
    mov.l r2, @r3
    bsr pad_port_check_count
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bt .L_0600C320
    mov.l .L_pad_port_skips_rest_0600C2C4, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_0600C26C
    mov.l @r10, r1
    mov.l .L_pad_port_wants_kind_0600C2EC, r3
    add #-0x1, r1
    mov.l r1, @r10
    mov.b r13, @r3
.L_0600C26C:
    bsr pad_port_check_end
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt .L_0600C320
.L_0600C278:
    mov.l .L_pad_port_skips_rest_0600C2C4, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600C316
    mov.l .L_pad_port_skips_rest_0600C2C4, r1
    mov.l .L_pad_port_bytes_left_0600C2CC, r0
    mov.b r9, @r1
    mov.b @r0, r2
    extu.b r2, r2
    mov.l @r14, r3
    shll r2
    add r3, r2
    cmp/hi r12, r2
    bf .L_0600C2F0
    mov r12, r1
    mov.l .L_pad_port_skips_rest_0600C2C4, r3
    mov.b r13, @r3
    mov.l @r14, r2
    sub r2, r1
    mov #0x0, r2
    cmp/gt r1, r2
    addc r2, r1
    shar r1
    mov.b @r0, r2
    sub r1, r2
    mov.b r2, @r0
    bra .L_0600C30A
    mov.l r12, @r14
    .2byte 0xFFFF
    .balign 4
.L_pad_port_wants_data_0600C2B4:
    .4byte pad_port_wants_data
.L_pad_port_wants_size_0600C2B8:
    .4byte pad_port_wants_size
.L_pad_port_max_bytes_0600C2BC:
    .4byte pad_port_max_bytes
.L_pad_port_bytes_kept_0600C2C0:
    .4byte pad_port_bytes_kept
.L_pad_port_skips_rest_0600C2C4:
    .4byte pad_port_skips_rest
.L_pad_port_data_goes_on_0600C2C8:
    .4byte pad_port_data_goes_on
.L_pad_port_bytes_left_0600C2CC:
    .4byte pad_port_bytes_left
.L_pad_port_kept_left_0600C2D0:
    .4byte pad_port_kept_left
.L_pad_port_data_whole_0600C2D4:
    .4byte pad_port_data_whole
.L_pad_port_data_step_0600C2D8:
    .4byte pad_port_data_step
.L_pad_port_data_from_0600C2DC:
    .4byte pad_port_data_from
.L_pool_0600C2E0:
    .4byte SMPC_OREG0
.L_pad_port_rest_end_0600C2E4:
    .4byte pad_port_rest_end
.L_pad_port_device_count_0600C2E8:
    .4byte pad_port_device_count
.L_pad_port_wants_kind_0600C2EC:
    .4byte pad_port_wants_kind
.L_0600C2F0:
    mov.b @r0, r3
    extu.b r3, r3
    mov.l @r14, r2
    shll r3
    mov.l .L_pad_port_bytes_left_0600C3D0, r1
    add r3, r2
    mov.l r2, @r14
    mov.l .L_pad_port_wants_kind_0600C3CC, r3
    mov.b r13, @r3
    mov.l @r10, r2
    add #-0x1, r2
    mov.l r2, @r10
    mov.b r9, @r1
.L_0600C30A:
    bsr pad_port_check_end
    nop
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt .L_0600C320
.L_0600C316:
    mov.l @r10, r3
    cmp/pl r3
    bf .L_0600C320
    bra .L_0600BFFC
    nop
.L_0600C320:
    mov.l @r10, r1
    cmp/pl r1
    bt .L_0600C32E
    mov.l .L_pad_port_port_0600C3D4, r2
    mov.l @r2, r3
    add #0x1, r3
    mov.l r3, @r2
.L_0600C32E:
    mov.b @r11, r2
    tst r2, r2
    bf .L_0600C34A
.L_0600C334:
    mov.l .L_pad_port_port_0600C3D4, r0
    mov #0x2, r1
    mov.l @r0, r3
    cmp/ge r1, r3
    bt .L_0600C342
    bra .L_0600BF4E
    nop
.L_0600C342:
    bra .L_0600C34A
    nop
.L_0600C346:
    mov #0x3, r3
    mov.b r3, @r11
.L_0600C34A:
    mov.l .L_pool_0600C3D8, r6
    mov.l .L_pad_port_continue_bit_0600C3DC, r4
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0600C36C
    mov.b @r4, r5
    cmp/eq #0x1, r0
    bt .L_0600C36C
    cmp/eq #0x2, r0
    bt .L_0600C374
    cmp/eq #0x3, r0
    bt .L_0600C36C
    cmp/eq #0x4, r0
    bt .L_0600C36C
    bra .L_0600C37E
    nop
.L_0600C36C:
    mov.w .L_wpool_0600C3C8, r0
    and r5, r0
    bra .L_0600C37C
    or #0x40, r0
.L_0600C374:
    not r5, r5
    mov.b r5, @r4
    mov.b @r4, r0
    and #0x80, r0
.L_0600C37C:
    mov.b r0, @r6
.L_0600C37E:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
