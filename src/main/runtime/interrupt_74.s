/* interrupt_74: CCE's 06009250-06009255
 * The small routine for interrupt 74h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_74
interrupt_74:
    mov #0x74, r0
    bra .L_06009598
    shll2 r0
