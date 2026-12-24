/* interrupt_8c: CCE's 060092E0-060092E5
 * The small routine for interrupt 8Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_8c
interrupt_8c:
    mov #-0x74, r0
    bra .L_06009598
    shll2 r0
