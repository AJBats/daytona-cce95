/* interrupt_86: CCE's 060092BC-060092C1
 * The small routine for interrupt 86h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_86
interrupt_86:
    mov #-0x7A, r0
    bra .L_06009598
    shll2 r0
