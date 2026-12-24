/* interrupt_39: CCE's 060090EE-060090F3
 * The small routine for interrupt 39h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_39
interrupt_39:
    mov #0x39, r0
    bra .L_06009598
    shll2 r0
