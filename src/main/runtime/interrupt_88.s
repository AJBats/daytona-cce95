/* interrupt_88: CCE's 060092C8-060092CD
 * The small routine for interrupt 88h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_88
interrupt_88:
    mov #-0x78, r0
    bra .L_06009598
    shll2 r0
