/* interrupt_8b: CCE's 060092DA-060092DF
 * The small routine for interrupt 8Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_8b
interrupt_8b:
    mov #-0x75, r0
    bra .L_06009598
    shll2 r0
