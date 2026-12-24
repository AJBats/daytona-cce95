/* cce_illegal_slot: CCE's 0600738A-06007397
 * CCE's routine for an illegal instruction in a delay slot. */
    .global cce_illegal_slot
cce_illegal_slot:
    mov #0x1, r4
    mov.l @r15, r5
    mov.l .L_print_exception_060073A8, r0
    jsr @r0
    nop
    rte
    nop
