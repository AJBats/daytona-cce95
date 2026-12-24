/* find_song: CCE's 2922-299F
 * Finds song d3 of sequence bank d2 in the sound map. a2 is its data, carry says it isn't there. */
    .global find_song
find_song:
    lea 0x500.w, a2
    moveq #31, d5
.L_2928:
    move.b (a2), d4
    bmi.s .L_2948
    move.b d4, d6
    andi.b #0x70, d4
    cmpi.b #0x10, d4
    bne.s .L_2940
    andi.b #0xf, d6
    cmp.b d6, d2
    beq.s .L_296C
.L_2940:
    lea 0x8(a2), a2
    dbra d5, .L_2928
.L_2948:
    bset #0x6, 0x423.w
    ori.b #0x1, ccr
    rts
.L_2954:
    bset #0x2, 0x421.w
    ori.b #0x1, ccr
    rts
.L_2960:
    bset #0x0, 0x422.w
    ori.b #0x1, ccr
    rts
.L_296C:
    bclr #0x6, 0x423.w
    move.l (a2)+, d2
    move.b (a2)+, d4
    bpl.s .L_2960
    bclr #0x0, 0x422.w
    andi.l #0xfffff, d2
    movea.l d2, a2
    andi.w #0xff, d3
    cmp.w (a2), d3
    bcc.s .L_2954
    bclr #0x2, 0x421.w
    add.w d3, d3
    add.w d3, d3
    adda.l 0x2(a2,d3.w), a2
    or.w d0, d0
    rts
