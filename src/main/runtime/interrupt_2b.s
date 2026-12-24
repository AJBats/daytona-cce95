/* interrupt_2b: CCE's 0600909A-0600909F
 * The small routine for interrupt 2Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_2b
interrupt_2b:
    mov #0x2B, r0
    bra .L_06009598
    shll2 r0
