/* interrupt_8f: CCE's 060092F2-060092F7
 * The small routine for interrupt 8Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_8f
interrupt_8f:
    mov #-0x71, r0
    bra .L_06009598
    shll2 r0
