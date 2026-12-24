/* interrupt_8d: CCE's 060092E6-060092EB
 * The small routine for interrupt 8Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_8d
interrupt_8d:
    mov #-0x73, r0
    bra .L_06009598
    shll2 r0
