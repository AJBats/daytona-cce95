/* get_interrupt_routine: CCE's 060101D4-060101EB
 * r0 = the routine set for interrupt r4. */
    .global get_interrupt_routine
get_interrupt_routine:
    mov.l .L_interrupt_routines_060101E0, r1
    mov r4, r0
    shll2 r0
    rts
    mov.l @(r0, r1), r0
    .2byte 0xFFFF
    .balign 4
.L_interrupt_routines_060101E0:
    .4byte interrupt_routines
.L_pool_060101E4:
    .4byte SYS_SETUINT
.L_interrupt_vectors_by_source_060101E8:
    .4byte interrupt_vectors_by_source
