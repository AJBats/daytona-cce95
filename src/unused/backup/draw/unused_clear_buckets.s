/* unused_clear_buckets: CCE's 0602FB10-0602FB2F
 * Empties both CPUs' depth buckets. */
    .global unused_clear_buckets
unused_clear_buckets:
    mov.l .L_pool_0602FB28, r1
    mov #0x0, r0
    mov.l .L_pool_0602FB2C, r2
.L_0602FB16:
    mov.l r0, @-r1
    mov.l r0, @-r1
    mov.l r0, @-r1
    dt r2
    bf/s .L_0602FB16
    mov.l r0, @-r1
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0602FB28:
    .4byte BUCKET_FLAGS
.L_pool_0602FB2C:
    .4byte 0x00000500
