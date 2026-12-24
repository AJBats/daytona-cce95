/* cce_illegal_command: CCE's 0600737C-06007389
 * CCE's routine for an illegal instruction. */
    .global cce_illegal_command
cce_illegal_command:
    mov #0x0, r4
    mov.l @r15, r5
    mov.l .L_print_exception_060073A8, r0
    jsr @r0
    nop
    rte
    nop
