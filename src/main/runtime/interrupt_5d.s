/* interrupt_5d: CCE's 060091C6-060091CB
 * The small routine for interrupt 5Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_5d
interrupt_5d:
    mov #0x5D, r0
    bra .L_06009598
    shll2 r0
