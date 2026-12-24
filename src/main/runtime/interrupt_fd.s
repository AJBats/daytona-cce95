/* interrupt_fd: CCE's 06009586-0600958B
 * The small routine for interrupt FDh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_fd
interrupt_fd:
    mov #-0x3, r0
    bra .L_06009598
    shll2 r0
