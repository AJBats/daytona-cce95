/* wait_and_mask_all: CCE's 060072E4-060072FF
 * Counts r0 down with interrupts let through, then lets none through. */
    .global wait_and_mask_all
wait_and_mask_all:
    mov #0x0, r0
    ldc r0, sr
    mov.l .L_pool_060072FC, r0
.L_060072EA:
    dt r0
    bf .L_060072EA
    mov #-0x10, r0
    ldc r0, sr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_060072F8:
    .4byte MASTER_STACK
.L_pool_060072FC:
    .4byte 0x000010C2
