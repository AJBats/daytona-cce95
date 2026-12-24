/* interrupt_5b: CCE's 060091BA-060091BF
 * The small routine for interrupt 5Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_5b
interrupt_5b:
    mov #0x5B, r0
    bra .L_06009598
    shll2 r0
