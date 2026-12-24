/* link_open: CCE's 06037406-0603746B
 * 0 and the link running if the other console answers, else -1; turns the reset button off while
 * linked. */
    .global link_open
link_open:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060374F0, r0
    mov.b @r0, r0
    cmp/eq #0x0, r0
    bt/s .L_06037420
    mov #0x0, r5
    cmp/eq #0x1, r0
    bt .L_06037424
    cmp/eq #0x2, r0
    bt .L_06037424
    bra .L_06037420
    nop
.L_06037420:
    bra .L_06037426
    mov #-0x1, r14
.L_06037424:
    mov r5, r14
.L_06037426:
    exts.b r14, r3
    tst r3, r3
    bf .L_06037464
    mov.l .L_pool_060374EC, r3
    mov #0x1, r4
    mov.l .L_pool_060374FC, r2
    mov.w r4, @r3
    mov.b r4, @r2
    mov.l .L_pool_060374DC, r1
    mov.l .L_pool_060374E0, r3
    mov.w r5, @r1
    mov.b r4, @r3
    mov.l .L_pool_06037500, r2
    mov.b r5, @r2
    mov.l .L_pool_06037504, r5
.L_06037444:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_06037444
    mov #0x1A, r3
    mov.l .L_pool_06037508, r2
    mov.b r4, @r5
    mov.b r3, @r2
.L_06037456:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06037456
    mov.l .L_pool_0603750C, r3
    jsr @r3
    nop
.L_06037464:
    lds.l @r15+, pr
    mov r14, r0
    rts
    mov.l @r15+, r14
