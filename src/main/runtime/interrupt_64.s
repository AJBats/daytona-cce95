/* interrupt_64: CCE's 060091F0-060091F5
 * The small routine for interrupt 64h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_64
interrupt_64:
    mov #0x64, r0
    bra .L_06009598
    shll2 r0
