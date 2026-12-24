/* interrupt_cd: CCE's 06009466-0600946B
 * The small routine for interrupt CDh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_cd
interrupt_cd:
    mov #-0x33, r0
    bra .L_06009598
    shll2 r0
