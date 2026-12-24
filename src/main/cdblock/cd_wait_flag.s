/* cd_wait_flag: CCE's 06009838-06009865
 * Waits until cd_flag_set, with a limit. */
    .global cd_wait_flag
cd_wait_flag:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06009910, r13
    add #-0x4, r15
    mov.l r4, @r15
.L_06009846:
    mov.l @r15, r4
    bsr cd_flag_set
    nop
    tst r0, r0
    bt .L_06009854
    bra .L_0600985C
    mov #0x0, r0
.L_06009854:
    add #0x1, r14
    cmp/ge r13, r14
    bf .L_06009846
    mov #-0x1, r0
.L_0600985C:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
