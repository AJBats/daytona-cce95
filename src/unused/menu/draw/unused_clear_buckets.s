/* unused_clear_buckets: CCE's 0603A550-0603A56F
 * Empties both CPUs' depth buckets. */
    .global unused_clear_buckets
unused_clear_buckets:
    mov.l .L_pool_0603A568, r1
    mov #0x0, r0
    mov.l .L_pool_0603A56C, r2
.L_0603A556:
    mov.l r0, @-r1
    mov.l r0, @-r1
    mov.l r0, @-r1
    dt r2
    bf/s .L_0603A556
    mov.l r0, @-r1
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0603A568:
    .4byte BUCKET_FLAGS
.L_pool_0603A56C:
    .4byte 0x00000500
