/* link_send_packet_slave: CCE's 0600845C-06008471
 * On the slave CPU: sends the packet at link_packet. */
    .global link_send_packet_slave
link_send_packet_slave:
    mov.l r14, @-r15
    mov.l .L_pool_060084EC, r14
    mov.l .L_pool_060084DC, r0
    mov.l @r14, r14
    mov.l .L_serial_send_dma_060084F0, r3
    mov r14, r4
    mov.b @(r0, r14), r5
    add #0x1, r4
    extu.b r5, r5
    jmp @r3
    mov.l @r15+, r14
