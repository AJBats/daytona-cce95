/* slave_loop: CCE's 06007430-06007497
 * What the slave CPU runs: waits for a routine in 06005100, calls it, clears the place.
 *
 * Ultimate: with its interrupts off. The slave gets VDP2's blanks as levels, for as long as they last, and its handler for
 * them is the BIOS's, which only returns: with them on it took the same interrupt after every instruction or two, and
 * work that ran into a vertical blank lost 2 to 3 ms there. No job waits for an interrupt: its start is
 * a flag the slave reads (TIER's neighbor, FTCSR). The link cable's bytes do come by one, and link_start_serial, which is
 * a job, lets those alone through (level 15; SR's mask goes to 14 and stays there). */
    .global slave_loop
slave_loop:
    stc sr, r0
    or #0xF0, r0
    ldc r0, sr
    sts.l pr, @-r15
    mov.l .L_pool_0600747C, r0
    mov.l .L_pool_06007480, r1
    mov.l r0, @r1
.L_06007438:
    mov.l @r1, r0
    tst r0, r0
    bf .L_06007438
    lds.l @r15+, pr
    mov.l .L_pool_06007484, r1
    mov #0x0, r0
    mov.w r0, @r1
    mov.l .L_pool_06007488, r1
    mov.w r0, @r1
    mov.l .L_pool_0600748C, r1
    mov #0x1, r0
    mov.b r0, @r1
.L_06007452:
    mov.l .L_pool_0600748C, r1
.L_06007454:
    mov.b @(1, r1), r0
    tst #0x80, r0
    bt .L_06007454
    mov #0x0, r0
    mov.b r0, @(1, r1)
    mov.l .L_pool_06007490, r1
    mov.l r0, @r1
    mov.l r0, @(4, r1)
    mov.l .L_pool_06007494, r1
    mov.l @(0, r1), r0
    sts.l pr, @-r15
    jsr @r0
    nop
    lds.l @r15+, pr
    mov.l .L_pool_06007480, r1
    mov #0x0, r0
    bra .L_06007452
    mov.l r0, @(0, r1)
    .balign 4
.L_pool_0600747C:
    .4byte 0x534C4156
.L_pool_06007480:
    .4byte SLAVE_ROUTINE_THROUGH
.L_pool_06007484:
    .4byte SH2_IPRA
.L_pool_06007488:
    .4byte SH2_IPRB
.L_pool_0600748C:
    .4byte SH2_TIER
.L_pool_06007490:
    .4byte 0x46005100
.L_pool_06007494:
    .4byte SLAVE_ROUTINE
