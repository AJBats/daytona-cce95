/* set_effect: CCE's 37F0-38D5
 * MIDI controller 91, and command 83: finds effect d3 in the sound map and lets load_effect begin. */
    .global set_effect
set_effect:
    cmpi.b #0x10, d3
    bcc.s .L_37E8
    move.b d3, d1
    ori.b #0x20, d1
    moveq #48, d3
    lea 0x500.w, a0
    moveq #31, d7
.L_3804:
    move.b (a0), d0
    bmi.s .L_37B8
    cmp.b d0, d1
    beq.s .L_3816
    lea 0x8(a0), a0
    dbra d7, .L_3804
    bra.s .L_37B8
.L_3816:
    bclr #0x1, 0x422.w
    move.l (a0)+, d0
    andi.l #0xfffff, d0
    move.l (a0), d2
    bpl.s .L_37C0
    bclr #0x2, 0x422.w
    andi.l #0xfffff, d2
    movea.l d0, a0
    move.l d0, 0x1858(a6)
    lea 0x500.w, a1
    moveq #31, d7
.L_3840:
    move.b (a1), d0
    bmi.s .L_37C8
    bclr #0x3, 0x422.w
    andi.b #0x70, d0
    cmp.b d0, d3
    beq.s .L_385E
    lea 0x8(a1), a1
    dbra d7, .L_3840
    bra.w .L_37C8
.L_385E:
    move.l (a1)+, d5
    move.w d5, d3
    andi.w #0x1fff, d3
    bne.w .L_37D0
    bclr #0x4, 0x422.w
    andi.l #0xfe000, d5
    move.l (a1), d3
    andi.l #0xfffff, d3
    cmpi.l #0x20041, d3
    bcc.w .L_37E0
    bclr #0x3, 0x421.w
    move.l d5, 0x1850(a6)
    move.l d3, 0x1854(a6)
    move.b 0x22(a0), 0x1830(a6)
    move.l #0x4000, d1
    move.b 0x20(a0), d0
    andi.w #0x3, d0
    beq.s .L_38AE
    lsl.l d0, d1
.L_38AE:
    addi.l #0x40, d1
    moveq #0, d4
    move.b 0x21(a0), d4
    beq.s .L_38C0
    mulu #0xa00, d4
.L_38C0:
    add.l d4, d1
    cmp.l d1, d3
    bcs.w .L_37D8
    bclr #0x5, 0x422.w
    move.b #0x8, 0x1832(a6)
    rts
