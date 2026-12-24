/* link_send_pads: CCE's 060085CA-0600861F
 * Sends this console's two pads, their type and the value r4 in one packet. */
    .global link_send_pads
link_send_pads:
    mov.l .L_link_pads_out_06008614, r3
    mov.l .L_DAT_060072C4_06008618, r2
    mov r3, r5
    mov.w @r2, r0
    mov.w r0, @r3
    mov.w @(2, r2), r0
    mov.w r0, @(2, r3)
    mov.w @(4, r2), r0
    mov.w r0, @(4, r3)
    mov.w @(6, r2), r0
    mov.w r0, @(6, r3)
    mov.w @(8, r2), r0
    mov.w r0, @(8, r3)
    mov.w @(10, r2), r0
    mov.w r0, @(10, r3)
    mov.l .L_pad_types_0600861C, r0
    mov.b @r0, r0
    mov.b r0, @(12, r5)
    mov.l r4, @(16, r5)
    mov r3, r4
    bra link_send_packet
    mov #0x14, r5
    .2byte 0xFFFF
    .balign 4
.L_link_packet_060085F8:
    .4byte link_packet
.L_link_send_packet_slave_060085FC:
    .4byte link_send_packet_slave
.L_run_on_slave_06008600:
    .4byte run_on_slave
.L_pool_06008604:
    .4byte link_state + 0x20000000
.L_link_sent_packets_06008608:
    .4byte link_sent_packets
.L_pool_0600860C:
    .4byte 0x20000000
.L_link_state_06008610:
    .4byte link_state
.L_link_pads_out_06008614:
    .4byte link_pads_out
.L_DAT_060072C4_06008618:
    .4byte DAT_060072C4
.L_pad_types_0600861C:
    .4byte pad_types
