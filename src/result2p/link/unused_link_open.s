/* unused_link_open: CCE's 06029F1A-06029F7F
 * 0 and the link running if the other console answers, else -1; turns the reset button off while
 * linked. */
    .global unused_link_open
unused_link_open:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602A004, r0
    mov.b @r0, r0
    cmp/eq #0x0, r0
    bt/s .L_06029F34
    mov #0x0, r5
    cmp/eq #0x1, r0
    bt .L_06029F38
    cmp/eq #0x2, r0
    bt .L_06029F38
    bra .L_06029F34
    nop
.L_06029F34:
    bra .L_06029F3A
    mov #-0x1, r14
.L_06029F38:
    mov r5, r14
.L_06029F3A:
    exts.b r14, r3
    tst r3, r3
    bf .L_06029F78
    mov.l .L_pool_0602A000, r3
    mov #0x1, r4
    mov.l .L_pool_0602A010, r2
    mov.w r4, @r3
    mov.b r4, @r2
    mov.l .L_pool_06029FF0, r1
    mov.l .L_pool_06029FF4, r3
    mov.w r5, @r1
    mov.b r4, @r3
    mov.l .L_pool_0602A014, r2
    mov.b r5, @r2
    mov.l .L_pool_0602A018, r5
.L_06029F58:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_06029F58
    mov #0x1A, r3
    mov.l .L_pool_0602A01C, r2
    mov.b r4, @r5
    mov.b r3, @r2
.L_06029F6A:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06029F6A
    mov.l .L_pool_0602A020, r3
    jsr @r3
    nop
.L_06029F78:
    lds.l @r15+, pr
    mov r14, r0
    rts
    mov.l @r15+, r14
