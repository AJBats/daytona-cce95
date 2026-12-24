/* interrupt_6f: CCE's 06009232-06009237
 * The small routine for interrupt 6Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_6f
interrupt_6f:
    mov #0x6F, r0
    bra .L_06009598
    shll2 r0
