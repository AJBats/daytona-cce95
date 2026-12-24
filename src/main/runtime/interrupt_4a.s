/* interrupt_4a: CCE's 06009154-06009159
 * The small routine for interrupt 4Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_4a
interrupt_4a:
    mov #0x4A, r0
    bra .L_06009598
    shll2 r0
