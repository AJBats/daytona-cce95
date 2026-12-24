/* interrupt_4b: CCE's 0600915A-0600915F
 * The small routine for interrupt 4Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_4b
interrupt_4b:
    mov #0x4B, r0
    bra .L_06009598
    shll2 r0
