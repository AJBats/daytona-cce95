/* unused_link_start: CCE's 06029F02-06029F19
 * Starts the link's kernel routines and clears link_state. */
    .global unused_link_start
unused_link_start:
    sts.l pr, @-r15
    mov.l .L_pool_0602A008, r3
    jsr @r3
    nop
    mov.l .L_pool_0602A00C, r2
    jsr @r2
    nop
    mov.l .L_pool_06029FF0, r2
    mov #0x0, r3
    lds.l @r15+, pr
    rts
    mov.w r3, @r2
