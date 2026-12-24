/* link_send_packet: CCE's 06008472-0600852F
 * Makes a packet of the r5 bytes at r4 (number, length, bytes, check byte) and lets the slave CPU
 * send it. FE and FF inside are sent as two bytes. */
    .global link_send_packet
link_send_packet:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x3, r12
    mov.l .L_link_sent_packets_060084F8, r3
    mov.l r11, @-r15
    mov.l .L_pool_060084F4, r7
    mov r4, r11
    mov.w .L_wpool_060084DA, r1
    mov #0x0, r4
    mov.b @(2, r7), r0
    mov r4, r13
    add #0x1, r0
    mov.b r0, @(2, r7)
    add #-0x1, r0
    exts.b r0, r7
    and r7, r12
    shll2 r12
    shll2 r12
    shll2 r12
    add r3, r12
    mov r12, r6
    add #0x1, r6
    not r7, r0
    mov.b r1, @r6
    and #0x7F, r0
    add #0x1, r6
    mov #0x7F, r1
    and r7, r1
    mov.b r1, @r6
    add #0x1, r6
    mov.b r0, @r6
    mov.w .L_wpool_060084D2, r7
    cmp/pl r5
    add #0x1, r6
    mov.b r5, @r6
    add #0x1, r6
    bf/s .L_0600850A
    mov r13, r0
.L_060084BE:
    mov.b @r11+, r4
    extu.b r4, r4
    cmp/ge r7, r4
    bf .L_060084FC
    mov r4, r2
    mov.b r7, @r6
    add #0x2, r2
    add #0x1, r6
    bra .L_060084FE
    mov.b r2, @r6
.L_wpool_060084D2:
    .2byte 0x00FE
.L_wpool_060084D4:
    .2byte 0xFE00
.L_wpool_060084D6:
    .2byte 0x00C7
.L_wpool_060084D8:
    .2byte 0xFE02
.L_wpool_060084DA:
    .2byte 0x00FF
    .balign 4
.L_pool_060084DC:
    .4byte 0x20000000
.L_link_state_060084E0:
    .4byte link_state
.L_link_records_060084E4:
    .4byte link_records
.L_fill_bytes_060084E8:
    .4byte fill_bytes
.L_pool_060084EC:
    .4byte link_packet + 0x20000000
.L_serial_send_dma_060084F0:
    .4byte serial_send_dma
.L_pool_060084F4:
    .4byte link_state + 0x20000000
.L_link_sent_packets_060084F8:
    .4byte link_sent_packets
.L_060084FC:
    mov.b r4, @r6
.L_060084FE:
    add #0x1, r6
    add r0, r4
    add #0x1, r0
    cmp/ge r5, r0
    bf/s .L_060084BE
    xor r4, r13
.L_0600850A:
    extu.b r13, r2
    cmp/ge r7, r2
    bf .L_06008516
    mov.b r7, @r6
    add #0x2, r13
    add #0x1, r6
.L_06008516:
    mov.b r13, @r6
    mov.l .L_link_packet_060085F8, r2
    add #0x1, r6
    mov.l .L_link_send_packet_slave_060085FC, r4
    sub r12, r6
    mov.l .L_run_on_slave_06008600, r3
    add #-0x1, r6
    mov.b r6, @r12
    mov.l r12, @r2
    mov.l @r15+, r11
    mov.l @r15+, r12
    jmp @r3
    mov.l @r15+, r13
