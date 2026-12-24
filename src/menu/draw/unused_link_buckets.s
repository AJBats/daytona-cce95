/* unused_link_buckets: CCE's 0603A4E4-0603A50B
 * Links depth buckets into the command list: r4 = the last command so far, r5 = the top bucket, r6
 * = how many. */
    .global unused_link_buckets
unused_link_buckets:
    mov.l .L_pool_0603A508, r7
    mov #0x0, r2
.L_0603A4E8:
    mov.w @r5, r0
    tst r0, r0
    bt/s .L_0603A4FE
    mov r4, r1
    shll2 r1
    shll r1
    add r7, r1
    mov.w r0, @(2, r1)
    mov.w r2, @r5
    mov.w @(2, r5), r0
    mov r0, r4
.L_0603A4FE:
    dt r6
    bf/s .L_0603A4E8
    add #-0x4, r5
    rts
    mov r4, r8
    .balign 4
.L_pool_0603A508:
    .4byte 0x0601B000
