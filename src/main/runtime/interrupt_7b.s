/* interrupt_7b: CCE's 0600927A-0600927F
 * The small routine for interrupt 7Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_7b
interrupt_7b:
    mov #0x7B, r0
    bra .L_06009598
    shll2 r0
