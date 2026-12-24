/* link_exchange: CCE's 06008620-0600877B
 * A frame's exchange over the cable: sends the pads, waits for the other console's packet, asking
 * again as it waits, and fills link_records for both. Without a link it copies the pads. */
    .global link_exchange
link_exchange:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06008764, r13
    add #-0x8, r15
    mov.l .L_link_state_06008768, r3
    mov.l r4, @r15
    add r13, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_06008644
    bra .L_06008746
    nop
.L_06008644:
    mov.l .L_link_state_06008768, r0
    mov #0x1, r5
    mov.l .L_link_records_0600876C, r6
    mov r5, r10
    mov.b @(r0, r13), r0
    cmp/eq #0x1, r0
    mov.l .L_link_state_06008768, r0
    movt r4
    add #-0x1, r4
    neg r4, r4
    mov r4, r12
    mov r4, r3
    shll2 r12
    add r3, r12
    shll2 r12
    exts.b r12, r12
    add r6, r12
    sub r4, r10
    mov r10, r3
    shll2 r10
    add r3, r10
    shll2 r10
    exts.b r10, r10
    add r13, r0
    mov.b @(1, r0), r0
    cmp/eq #0x4, r0
    bf/s .L_0600870A
    add r6, r10
    mov.l .L_link_state_06008768, r2
    add r13, r2
    mov.b @(4, r2), r0
    tst r0, r0
    bf .L_06008694
    mov r5, r0
    mov.l .L_link_state_06008768, r3
    add r13, r3
    mov.b r0, @(4, r3)
    mov.l @r15, r4
    bsr link_send_pads
    nop
.L_06008694:
    mov.l .L_link_pads_out_06008770, r2
    mov.l @r2, r3
    mov.l r3, @r12
    mov.l @(4, r2), r3
    mov.l r3, @(4, r12)
    mov.l @(8, r2), r3
    mov.l r3, @(8, r12)
    mov.l @(12, r2), r3
    mov.l r3, @(12, r12)
    mov.l @(16, r2), r3
    bsr link_next_packet
    mov.l r3, @(16, r12)
    tst r0, r0
    bf/s .L_060086EE
    mov r0, r8
    mov #0x5, r9
    mov.w .L_wpool_0600875A, r14
    mov.w .L_wpool_0600875C, r3
    mov.w .L_wpool_0600875E, r11
    mov.w r3, @r14
    mov.b @r14, r2
    mov.w r11, @r14
    mov.w .L_wpool_06008760, r3
    mov.l r3, @(4, r15)
.L_060086C4:
    mov.b @r14, r0
    tst #0x80, r0
    bt .L_060086E4
    mov.w r11, @r14
    mov.l @(4, r15), r3
    add #-0x1, r3
    mov.l r3, @(4, r15)
    tst r3, r3
    bf .L_060086E0
    mov r9, r0
    mov.l .L_link_state_06008768, r2
    add r13, r2
    bra .L_0600870A
    mov.b r0, @(1, r2)
.L_060086E0:
    bsr link_send_again
    nop
.L_060086E4:
    bsr link_next_packet
    nop
    tst r0, r0
    bt/s .L_060086C4
    mov r0, r8
.L_060086EE:
    mov.l @r15, r4
    bsr link_send_pads
    nop
    mov.l @r8, r2
    mov.l r2, @r10
    mov.l @(4, r8), r2
    mov.l r2, @(4, r10)
    mov.l @(8, r8), r2
    mov.l r2, @(8, r10)
    mov.l @(12, r8), r2
    mov.l r2, @(12, r10)
    mov.l @(16, r8), r2
    bra .L_06008746
    mov.l r2, @(16, r10)
.L_0600870A:
    mov.l .L_DAT_060072C4_06008774, r5
    mov.l .L_pad_types_06008778, r4
    mov.w @r5, r0
    mov.w r0, @r12
    mov.w @(2, r5), r0
    mov.w r0, @(2, r12)
    mov.w @(4, r5), r0
    mov.w r0, @(4, r12)
    mov.w @(6, r5), r0
    mov.w r0, @(6, r12)
    mov.w @(8, r5), r0
    mov.w r0, @(8, r12)
    mov.w @(10, r5), r0
    mov.w r0, @(10, r12)
    mov.b @r4, r0
    mov.b r0, @(12, r12)
    mov.w @(12, r5), r0
    mov.w r0, @r10
    mov.w @(14, r5), r0
    mov.w r0, @(2, r10)
    mov.w @(16, r5), r0
    mov.w r0, @(4, r10)
    mov.w @(18, r5), r0
    mov.w r0, @(6, r10)
    mov.w @(20, r5), r0
    mov.w r0, @(8, r10)
    mov.w @(22, r5), r0
    mov.w r0, @(10, r10)
    mov.b @(1, r4), r0
    mov.b r0, @(12, r10)
.L_06008746:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600875A:
    .2byte 0xFE80
.L_wpool_0600875C:
    .2byte 0xA518
.L_wpool_0600875E:
    .2byte 0xA53E
.L_wpool_06008760:
    .2byte 0x0111
    .2byte 0xFFFF
    .balign 4
.L_pool_06008764:
    .4byte 0x20000000
.L_link_state_06008768:
    .4byte link_state
.L_link_records_0600876C:
    .4byte link_records
.L_link_pads_out_06008770:
    .4byte link_pads_out
.L_DAT_060072C4_06008774:
    .4byte DAT_060072C4
.L_pad_types_06008778:
    .4byte pad_types
