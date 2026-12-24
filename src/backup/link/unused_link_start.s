/* unused_link_start: CCE's 0603501A-06035031
 * Starts the link's kernel routines and clears link_state. */
    .global unused_link_start
unused_link_start:
    sts.l pr, @-r15
    mov.l .L_pool_06035120, r3
    jsr @r3
    nop
    mov.l .L_pool_06035124, r2
    jsr @r2
    nop
    mov.l .L_pool_06035108, r2
    mov #0x0, r3
    lds.l @r15+, pr
    rts
    mov.w r3, @r2
