/* interrupt_ff: CCE's 06009592-060095B7
 * The last of the 256 small interrupt routines, and the code all of them share: calls the routine
 * set for its number in interrupt_routines. */
    .global interrupt_ff
interrupt_ff:
    mov #-0x1, r0
    bra .L_06009598
    shll2 r0
.L_06009598:
    mov.l .L_interrupt_routines_060095B4, r1
    mov.l @(r0, r1), r2
    tst r2, r2
    bt .L_060095B0
    sts.l macl, @-r15
    sts.l mach, @-r15
    sts.l pr, @-r15
    jsr @r2
    nop
    lds.l @r15+, pr
    lds.l @r15+, mach
    lds.l @r15+, macl
.L_060095B0:
    rts
    nop
    .balign 4
.L_interrupt_routines_060095B4:
    .4byte interrupt_routines
