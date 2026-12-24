/* link_next_packet: CCE's 06008584-060085C9
 * r0 = the next packet in order that has come in, or 0. */
    .global link_next_packet
link_next_packet:
    mov.l .L_pool_0600860C, r5
    mov #0x7F, r4
    mov.l .L_link_state_06008610, r6
    mov #0x3, r7
    mov.l .L_link_state_06008610, r0
    add r5, r6
    add r5, r0
    add #0xC, r6
    mov.b @(3, r0), r0
    and r0, r4
    mov r4, r3
    and r7, r3
    add r3, r6
    mov.b @r6, r2
    cmp/eq r4, r2
    bt .L_060085A8
    rts
    mov #0x0, r0
.L_060085A8:
    mov.l .L_link_state_06008610, r3
    and r7, r4
    mov #-0x1, r2
    add r5, r3
    mov.b r2, @r6
    shll2 r4
    mov.b @(3, r3), r0
    shll2 r4
    add #0x1, r0
    shll r4
    mov.b r0, @(3, r3)
    mov.l .L_link_state_06008610, r0
    add r5, r0
    add #0x10, r0
    add r4, r0
    rts
    nop
