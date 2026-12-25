/* set_interrupt_routine: CCE's 060101B4-060101D3
 * Makes r5 the routine for interrupt r4: puts it in interrupt_routines and one of the 256 small
 * routines in the BIOS's table. */
    .global set_interrupt_routine
set_interrupt_routine:
    mov.l .L_interrupt_routines_060101E0, r0
    add #-0x8, r15
    mov.l .L_pool_060101E4, r2
    mov r4, r3
    mov.l .L_interrupt_vectors_by_source_060101E8, r1
    shll2 r3
    mov.l r4, @r15
    mov.l r3, @(4, r15)
    mov.l r5, @(r0, r3)
    mov.l @r2, r3
    mov.l @(4, r15), r5
    add r1, r5
    mov.l @r5, r5
    mov.l @r15, r4
    jmp @r3
    add #0x8, r15
