/* cdr_wait: CCE's 0600F6AE-0600F6CD
 * cdr_step until all is done. */
    .global cdr_wait
cdr_wait:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0600F834, r4
    bsr cdr_set_limit
    nop
.L_0600F6B8:
    bsr cdr_step
    nop
    cmp/eq #0x1, r0
    bt/s .L_0600F6B8
    mov r0, r14
    bsr cdr_set_limit
    mov #0x0, r4
    mov r14, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
