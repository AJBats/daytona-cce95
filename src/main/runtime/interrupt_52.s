/* interrupt_52: CCE's 06009184-06009189
 * The small routine for interrupt 52h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_52
interrupt_52:
    mov #0x52, r0
    bra .L_06009598
    shll2 r0
