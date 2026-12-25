/* link_receive_interrupt: CCE's 06008146-060083FD
 * On the slave CPU, for every byte that comes in: the hello, which says who is console 1 (M and S),
 * then the packets with their number, length and check byte. */
    .global link_receive_interrupt
link_receive_interrupt:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l .L_pool_060081FC, r14
    mov #0x3, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x2, r9
    mov.l .L_link_hello_count_06008204, r10
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r4, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_060081B4, r5
    add #-0xC, r15
    mov.l .L_link_player_found_06008200, r8
    mov.b @(5, r5), r0
    extu.b r0, r4
    mov.b @(4, r5), r0
    extu.b r0, r0
    mov.l r0, @(8, r15)
    mov.w .L_wpool_060081B6, r0
    mov.b r0, @(4, r5)
    mov.l .L_link_receive_step_06008208, r5
    mov #0x4, r7
    mov.b @(1, r14), r0
    mov #0x0, r13
    cmp/eq #0x1, r0
    bt/s .L_0600820C
    mov #-0x1, r6
    cmp/eq #0x2, r0
    bt .L_0600824E
    cmp/eq #0x3, r0
    bt .L_0600827A
    cmp/eq #0x4, r0
    bf .L_060081A2
    bra .L_060082B8
    nop
.L_060081A2:
    bra .L_060083D8
    nop
.L_wpool_060081A6:
    .2byte 0xFF0F
.L_wpool_060081A8:
    .2byte 0xFE16
.L_wpool_060081AA:
    .2byte 0xFE10
.L_wpool_060081AC:
    .2byte 0xFE02
.L_wpool_060081AE:
    .2byte 0xFE60
.L_wpool_060081B0:
    .2byte 0x0FFF
.L_wpool_060081B2:
    .2byte 0x0100
.L_wpool_060081B4:
    .2byte 0xFE00
.L_wpool_060081B6:
    .2byte 0x00BF
    .balign 4
.L_serial_init_060081B8:
    .4byte serial_init
.L_pool_060081BC:
    .4byte 0x06000310
.L_link_sent_interrupt_060081C0:
    .4byte link_sent_interrupt
.L_link_receive_interrupt_060081C4:
    .4byte link_receive_interrupt
.L_link_error_interrupt_060081C8:
    .4byte link_error_interrupt
.L_pool_060081CC:
    .4byte 0x0000F000
.L_pool_060081D0:
    .4byte 0x20000000
.L_link_state_060081D4:
    .4byte link_state
.L_link_start_serial_060081D8:
    .4byte link_start_serial
.L_run_on_slave_060081DC:
    .4byte run_on_slave
.L_link_sent_packets_060081E0:
    .4byte link_sent_packets
.L_fill_bytes_060081E4:
    .4byte fill_bytes
.L_link_records_060081E8:
    .4byte link_records
.L_serial_send_byte_060081EC:
    .4byte serial_send_byte
.L_link_hello_text_060081F0:
    .4byte link_hello_text
.L_serial_send_dma_060081F4:
    .4byte serial_send_dma
.L_link_send_hello_060081F8:
    .4byte link_send_hello
.L_pool_060081FC:
    .4byte link_state + 0x20000000
.L_link_player_found_06008200:
    .4byte link_player_found
.L_link_hello_count_06008204:
    .4byte link_hello_count
.L_link_receive_step_06008208:
    .4byte link_receive_step
.L_0600820C:
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_0600822C
    mov.l .L_serial_send_byte_060082C8, r2
    jsr @r2
    mov #0x2, r4
    mov.l .L_link_hello_text_060082CC, r4
    mov.l .L_serial_send_dma_060082D0, r3
    jsr @r3
    mov #0x10, r5
    mov.b r9, @r8
    mov #0x53, r2
    mov.l .L_link_my_letter_060082D4, r3
    mov.b r2, @r3
    bra .L_06008240
    mov #0x4D, r1
.L_0600822C:
    mov r4, r0
    cmp/eq #0x2, r0
    bt .L_06008236
    bra .L_060083D8
    nop
.L_06008236:
    mov #0x4D, r2
    mov.l .L_link_my_letter_060082D4, r3
    mov #0x53, r1
    mov.b r12, @r8
    mov.b r2, @r3
.L_06008240:
    mov.l .L_link_other_letter_060082D8, r0
    bra .L_06008246
    mov.b r1, @r0
.L_06008246:
    mov r9, r0
    mov.b r0, @(1, r14)
    bra .L_060083D8
    mov.l r13, @r10
.L_0600824E:
    mov.l .L_link_hello_text_060082CC, r3
    mov.l @r10, r2
    add r3, r2
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r4, r1
    bf .L_06008284
    mov.l @r10, r0
    add #0x1, r0
    cmp/eq #0x10, r0
    bt/s .L_0600826A
    mov.l r0, @r10
    bra .L_060083D8
    nop
.L_0600826A:
    mov.l .L_link_my_letter_060082D4, r2
    mov.l .L_serial_send_byte_060082C8, r3
    mov.b @r2, r4
    jsr @r3
    extu.b r4, r4
    mov r11, r0
    bra .L_060083D8
    mov.b r0, @(1, r14)
.L_0600827A:
    mov.l .L_link_other_letter_060082D8, r3
    mov.b @r3, r2
    extu.b r2, r2
    cmp/eq r2, r4
    bt .L_0600828A
.L_06008284:
    mov r12, r0
    bra .L_0600820C
    mov.b r0, @(1, r14)
.L_0600828A:
    mov r13, r4
.L_0600828C:
    mov r14, r3
    add #0xC, r3
    add r4, r3
    add #0x1, r4
    mov.b r6, @r3
    mov r14, r2
    add #0xC, r2
    add r4, r2
    add #0x1, r4
    cmp/ge r7, r4
    bf/s .L_0600828C
    mov.b r6, @r2
    mov.b @r8, r2
    mov r13, r0
    mov.b r2, @r14
    mov.b r0, @(3, r14)
    mov.b r0, @(2, r14)
    mov.b r0, @(4, r14)
    mov.b r0, @r5
    mov r7, r0
    bra .L_060083D8
    mov.b r0, @(1, r14)
.L_060082B8:
    mov.l .L_link_receive_check_060082DC, r8
    mov.w .L_wpool_060082C6, r2
    cmp/eq r2, r4
    bf .L_060082E0
    mov.b r12, @r5
    bra .L_060083D8
    mov.b r13, @r8
.L_wpool_060082C6:
    .2byte 0x00FF
    .balign 4
.L_serial_send_byte_060082C8:
    .4byte serial_send_byte
.L_link_hello_text_060082CC:
    .4byte link_hello_text
.L_serial_send_dma_060082D0:
    .4byte serial_send_dma
.L_link_my_letter_060082D4:
    .4byte link_my_letter
.L_link_other_letter_060082D8:
    .4byte link_other_letter
.L_link_receive_check_060082DC:
    .4byte link_receive_check
.L_060082E0:
    mov.l .L_link_receive_count_060083A8, r10
    mov.l .L_link_receive_number_060083AC, r3
    mov.b @r3, r0
    mov.b r0, @(4, r15)
    mov.b @(4, r15), r0
    extu.b r0, r0
    mov.l r0, @r15
    mov.b @r5, r0
    cmp/eq #0x1, r0
    bt .L_06008310
    cmp/eq #0x2, r0
    bt .L_0600831E
    cmp/eq #0x3, r0
    bt .L_06008338
    cmp/eq #0x4, r0
    bt .L_06008356
    cmp/eq #0x5, r0
    bt .L_0600834A
    cmp/eq #0x6, r0
    bt .L_060083B4
    cmp/eq #0x7, r0
    bt .L_0600839A
    bra .L_060083D8
    nop
.L_06008310:
    mov.l .L_link_receive_number_060083AC, r2
    extu.b r4, r0
    tst #0x80, r0
    bf/s .L_060083D6
    mov.b r4, @r2
    bra .L_060083D8
    mov.b r9, @r5
.L_0600831E:
    mov #0x7F, r2
    mov.l @r15, r1
    xor r2, r4
    cmp/eq r4, r1
    bf .L_060083D6
    mov.l @r15, r3
    mov r14, r2
    and r11, r3
    add #0xC, r2
    add r2, r3
    mov.b r6, @r3
    bra .L_060083D8
    mov.b r11, @r5
.L_06008338:
    mov.l .L_link_receive_length_060083B0, r2
    mov #0x20, r1
    mov r4, r0
    cmp/ge r1, r0
    bt/s .L_060083D6
    mov.l r4, @r2
    mov.l r13, @r10
    bra .L_0600838A
    mov.b r7, @r5
.L_0600834A:
    cmp/gt r12, r4
    bt .L_060083D6
    mov.w .L_wpool_060083A4, r2
    add r2, r4
    bra .L_06008362
    mov.b r7, @r5
.L_06008356:
    mov.w .L_wpool_060083A4, r2
    cmp/eq r2, r4
    bf .L_06008362
    mov #0x5, r1
    bra .L_060083D8
    mov.b r1, @r5
.L_06008362:
    mov.l @r10, r2
    mov.b @r8, r3
    add r4, r2
    xor r2, r3
    mov.b r3, @r8
    mov.l .L_link_receive_number_060083AC, r2
    mov r14, r3
    mov.l @r10, r1
    add #0x10, r3
    mov.b @r2, r0
    add #0x1, r1
    mov.l r1, @r10
    extu.b r0, r0
    and r11, r0
    shll2 r0
    shll2 r0
    shll r0
    add r3, r0
    add #-0x1, r1
    mov.b r4, @(r0, r1)
.L_0600838A:
    mov.l .L_link_receive_length_060083B0, r1
    mov.l @r10, r2
    mov.l @r1, r3
    cmp/eq r3, r2
    bf .L_060083D8
    mov #0x6, r2
    bra .L_060083D8
    mov.b r2, @r5
.L_0600839A:
    cmp/gt r12, r4
    bt .L_060083D6
    mov.w .L_wpool_060083A4, r3
    bra .L_060083C0
    add r3, r4
.L_wpool_060083A4:
    .2byte 0x00FE
    .2byte 0xFFFF
    .balign 4
.L_link_receive_count_060083A8:
    .4byte link_receive_count
.L_link_receive_number_060083AC:
    .4byte link_receive_number
.L_link_receive_length_060083B0:
    .4byte link_receive_length
.L_060083B4:
    mov.w .L_wpool_060084D2, r1
    cmp/eq r1, r4
    bf .L_060083C0
    mov #0x7, r2
    bra .L_060083D8
    mov.b r2, @r5
.L_060083C0:
    mov.b @r8, r1
    extu.b r1, r1
    cmp/eq r4, r1
    bf .L_060083D6
    mov.l @r15, r3
    mov r14, r2
    mov.b @(4, r15), r0
    and r3, r11
    add #0xC, r2
    add r2, r11
    mov.b r0, @r11
.L_060083D6:
    mov.b r13, @r5
.L_060083D8:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r0
    mov.l @r15+, r1
    mov.l @r15+, r2
    mov.l @r15+, r3
    mov.l @r15+, r4
    mov.l @r15+, r5
    mov.l @r15+, r6
    mov.l @r15+, r7
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    mov.l @r15+, r14
    rte
    nop
