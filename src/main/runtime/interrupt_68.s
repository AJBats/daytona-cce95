/* interrupt_68: CCE's 06009208-0600920D
 * The small routine for interrupt 68h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_68
interrupt_68:
    mov #0x68, r0
    bra .L_06009598
    shll2 r0
