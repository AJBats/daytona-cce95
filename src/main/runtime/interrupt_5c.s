/* interrupt_5c: CCE's 060091C0-060091C5
 * The small routine for interrupt 5Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_5c
interrupt_5c:
    mov #0x5C, r0
    bra .L_06009598
    shll2 r0
