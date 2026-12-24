/* interrupt_3b: CCE's 060090FA-060090FF
 * The small routine for interrupt 3Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_3b
interrupt_3b:
    mov #0x3B, r0
    bra .L_06009598
    shll2 r0
