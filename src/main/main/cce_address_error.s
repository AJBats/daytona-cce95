/* cce_address_error: CCE's 06007398-060073AB
 * CCE's routine for an address error. */
    .global cce_address_error
cce_address_error:
    mov #0x2, r4
    mov.l @r15, r5
    mov.l .L_print_exception_060073A8, r0
    jsr @r0
    nop
    rte
    nop
    .2byte 0x0000
    .balign 4
.L_print_exception_060073A8:
    .4byte print_exception
