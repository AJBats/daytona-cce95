/* interrupt_75: CCE's 06009256-0600925B
 * The small routine for interrupt 75h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_75
interrupt_75:
    mov #0x75, r0
    bra .L_06009598
    shll2 r0
