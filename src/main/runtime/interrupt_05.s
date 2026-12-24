/* interrupt_05: CCE's 06008FB6-06008FBB
 * The small routine for interrupt 05h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_05
interrupt_05:
    mov #0x5, r0
    bra .L_06009598
    shll2 r0
