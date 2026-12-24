/* interrupt_90: CCE's 060092F8-060092FD
 * The small routine for interrupt 90h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_90
interrupt_90:
    mov #-0x70, r0
    bra .L_06009598
    shll2 r0
