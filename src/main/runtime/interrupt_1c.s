/* interrupt_1c: CCE's 06009040-06009045
 * The small routine for interrupt 1Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_1c
interrupt_1c:
    mov #0x1C, r0
    bra .L_06009598
    shll2 r0
