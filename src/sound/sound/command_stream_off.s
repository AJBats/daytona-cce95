/* command_stream_off: CCE's 260E-265F
 * Command 86: ends what command 85 plays. */
    .global command_stream_off
command_stream_off:
    move.b (a0), d7
    andi.w #0x7, d7
    add.w d7, d7
    .global stream_off
stream_off:
    lea 0x100000.l, a5
    lea 0x7000.w, a6
    lea 0x1890(a6), a3
    lea 0x1000(a6), a2
    move.b (a3,d7.w), d4
    bpl.s .L_2638
    bclr #0x7, (a3,d7.w)
    jsr stream_slot_off(pc)
.L_2638:
    move.b 0x1(a3,d7.w), d4
    bpl.s .L_265E
    bclr #0x7, 0x1(a3,d7.w)
    .global stream_slot_off
stream_slot_off:
    andi.w #0x1f, d4
    lsl.w #0x6, d4
    move.b #0x0, 0x34(a2,d4.w)
    bclr #0x7, 0x3b(a2,d4.w)
    lsr.w #0x1, d4
    move.b #0x10, (a5,d4.w)
.L_265E:
    rts
