/* unused_link_open: CCE's 06035032-06035097
 * 0 and the link running if the other console answers, else -1; turns the reset button off while
 * linked. */
    .global unused_link_open
unused_link_open:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0603511C, r0
    mov.b @r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0603504C
    mov #0x0, r5
    cmp/eq #0x1, r0
    bt .L_06035050
    cmp/eq #0x2, r0
    bt .L_06035050
    bra .L_0603504C
    nop
.L_0603504C:
    bra .L_06035052
    mov #-0x1, r14
.L_06035050:
    mov r5, r14
.L_06035052:
    exts.b r14, r3
    tst r3, r3
    bf .L_06035090
    mov.l .L_pool_06035118, r3
    mov #0x1, r4
    mov.l .L_pool_06035128, r2
    mov.w r4, @r3
    mov.b r4, @r2
    mov.l .L_pool_06035108, r1
    mov.l .L_pool_0603510C, r3
    mov.w r5, @r1
    mov.b r4, @r3
    mov.l .L_pool_0603512C, r2
    mov.b r5, @r2
    mov.l .L_pool_06035130, r5
.L_06035070:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_06035070
    mov #0x1A, r3
    mov.l .L_pool_06035134, r2
    mov.b r4, @r5
    mov.b r3, @r2
.L_06035082:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06035082
    mov.l .L_pool_06035138, r3
    jsr @r3
    nop
.L_06035090:
    lds.l @r15+, pr
    mov r14, r0
    rts
    mov.l @r15+, r14
