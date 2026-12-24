/* interrupt_58: CCE's 060091A8-060091AD
 * The small routine for interrupt 58h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_58
interrupt_58:
    mov #0x58, r0
    bra .L_06009598
    shll2 r0
