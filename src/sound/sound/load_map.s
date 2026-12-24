/* load_map: CCE's 1E26-1ED7
 * Turns everything off and copies sound map d0 from the area maps at 0xA000 to 0x500. */
    .global load_map
load_map:
    bsr.w all_slots_off
    bsr.w fade_out
    bsr.w clear_effect_memory
    lea 0x500.w, a0
    moveq #63, d7
    moveq #0, d4
.L_1E3A:
    move.l d4, (a0)+
    dbra d7, .L_1E3A
    lea 0x4(a6), a0
    move.w #0x7f, d7
    moveq #0, d4
.L_1E4A:
    move.l d4, (a0)
    lea 0x20(a0), a0
    dbra d7, .L_1E4A
    lea 0x1000(a6), a0
    move.w #0x1f, d7
    moveq #0, d4
.L_1E5E:
    move.b d4, 0x0(a0)
    move.b d4, 0x34(a0)
    move.l d4, 0x8(a0)
    lea 0x40(a0), a0
    dbra d7, .L_1E5E
    lea 0xa000.l, a0
    lea 0xb000.l, a1
    andi.w #0xff, d0
    beq.w .L_1E9C
    subq.w #0x1, d0
.L_1E88:
    move.b (a0), d1
    bmi.s .L_1E96
    lea 0x8(a0), a0
    cmpa.l a0, a1
    bcs.s .L_1ED0
    bra.s .L_1E88
.L_1E96:
    addq.l #0x1, a0
    dbra d0, .L_1E88
.L_1E9C:
    lea 0x500.w, a2
    moveq #31, d7
.L_1EA2:
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    move.b (a0)+, (a2)+
    dbra d7, .L_1EA2
    lea 0x700(a5), a0
    move.w #0x13f, d7
    moveq #0, d0
.L_1EC0:
    move.l d0, (a0)+
    dbra d7, .L_1EC0
    bsr.w reserve_slots
    bsr.w fade_in
    rts
.L_1ED0:
    bset #0x1, 0x423.w
    rts
