/* interrupt_72: CCE's 06009244-06009249
 * The small routine for interrupt 72h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_72
interrupt_72:
    mov #0x72, r0
    bra .L_06009598
    shll2 r0
