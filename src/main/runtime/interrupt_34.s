/* interrupt_34: CCE's 060090D0-060090D5
 * The small routine for interrupt 34h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_34
interrupt_34:
    mov #0x34, r0
    bra .L_06009598
    shll2 r0
