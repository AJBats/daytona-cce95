/* interrupt_60: CCE's 060091D8-060091DD
 * The small routine for interrupt 60h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_60
interrupt_60:
    mov #0x60, r0
    bra .L_06009598
    shll2 r0
