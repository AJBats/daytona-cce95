/* command_init: CCE's 2696-271D
 * Command 10: up to five parts of the driver off, by the bytes after it. The main CPU gives it before it loads
 * a sound file, and waits for it (load_sounds in src/main), so from here on tone bank 0's code isn't called. */
    .global command_init
command_init:
    /* == Ultimate: tyre sounds == */
    clr.b 0x4e3.w
    move.w sr, -(a7)
    move.w #0x2700, sr
    move.b (a0)+, d0
    subq.b #0x1, d0
    bne.s .L_26BE
    movem.l a0, -(a7)
    movem.l a5, -(a7)
    jsr stop_all(pc)
    movem.l (a7)+, a5
    jsr release_all(pc)
    jsr clear_status(pc)
    movem.l (a7)+, a0
.L_26BE:
    move.b (a0)+, d0
    subq.b #0x1, d0
    bne.s .L_26D2
    moveq #7, d1
    moveq #0, d7
.L_26C8:
    jsr stream_off(pc)
    addq.w #0x2, d7
    dbra d1, .L_26C8
.L_26D2:
    move.b (a0)+, d0
    subq.b #0x1, d0
    bne.s .L_26E2
    moveq #0, d0
    move.b d0, 0x217(a5)
    move.b d0, 0x237(a5)
.L_26E2:
    lea 0x7000.w, a6
    lea 0x100000.l, a5
    move.b (a0)+, d0
    subq.b #0x1, d0
    bne.s .L_270E
    jsr clear_effect_sends(pc)
    jsr clear_effect_returns(pc)
    jsr clear_dsp_program(pc)
    jsr clear_dsp_addresses(pc)
    jsr clear_dsp_coefficients(pc)
    jsr clear_dsp_memory(pc)
    jsr write_effect_returns(pc)
.L_270E:
    move.b (a0)+, d0
    subq.b #0x1, d0
    bne.s .L_271A
    jsr clear_effect_returns(pc)
    bsr.s reset_sequences
.L_271A:
    move.w (a7)+, sr
    rts
