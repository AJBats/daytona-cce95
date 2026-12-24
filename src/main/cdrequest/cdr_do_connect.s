/* cdr_do_connect: CCE's 0600F848-0600F8A9
 * The step for cdr_ask_connect. */
    .global cdr_do_connect
cdr_do_connect:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cdr_memory_0600F960, r14
    mov.l r4, @r15
    mov.l @r14, r13
    mov.w .L_wpool_0600F94E, r0
    mov.l @(r0, r13), r0
    cmp/eq #0x1, r0
    bf .L_0600F880
    mov.w .L_wpool_0600F950, r0
    mov.l .L_cd_set_connection_0600F964, r3
    jsr @r3
    mov.l @(r0, r13), r4
    mov r0, r4
    mov.l @r15, r2
    tst r4, r4
    mov.l @r2, r3
    add #0x1, r3
    bf/s .L_0600F87C
    mov.l r3, @r2
    mov.l @r14, r2
    mov #0x2, r3
    mov.w .L_wpool_0600F94E, r0
    mov.l r3, @(r0, r2)
.L_0600F87C:
    bsr cdr_keep_status
    nop
.L_0600F880:
    mov.l @r14, r0
    mov.w .L_wpool_0600F94E, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600F89A
    bsr cdr_flag_set
    mov #0x40, r4
    tst r0, r0
    bt .L_0600F89A
    mov #0x0, r2
    mov.w .L_wpool_0600F94E, r0
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
.L_0600F89A:
    mov.l @r14, r0
    mov.w .L_wpool_0600F94E, r1
    mov.l @(r0, r1), r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
