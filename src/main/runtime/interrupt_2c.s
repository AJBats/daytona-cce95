/* interrupt_2c: CCE's 060090A0-060090A5
 * The small routine for interrupt 2Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_2c
interrupt_2c:
    mov #0x2C, r0
    bra .L_06009598
    shll2 r0
