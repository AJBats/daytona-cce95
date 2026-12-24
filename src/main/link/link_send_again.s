/* link_send_again: CCE's 06008530-06008583
 * Sends the last three packets again. */
    .global link_send_again
link_send_again:
    mov.l r14, @-r15
    mov #0x3, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov r14, r12
    mov.l .L_pool_06008604, r13
    tst r12, r12
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.b @(2, r13), r0
    mov r0, r13
    bt/s .L_06008574
    add #-0x3, r13
    mov.l .L_run_on_slave_06008600, r9
    mov.l .L_link_packet_060085F8, r10
    mov.l .L_link_sent_packets_06008608, r11
.L_06008554:
    mov r13, r4
    and r14, r4
    shll2 r4
    shll2 r4
    shll2 r4
    add r11, r4
    mov.b @r4, r0
    tst r0, r0
    bt/s .L_06008570
    add #0x1, r13
    mov.l r4, @r10
    mov.l .L_link_send_packet_slave_060085FC, r4
    jsr @r9
    nop
.L_06008570:
    dt r12
    bf .L_06008554
.L_06008574:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
