/* clear_buckets: CCE's 060477B4-060477D3
 * Empties both CPUs' depth buckets. */
    .global clear_buckets
clear_buckets:
    mov.l .L_pool_060477CC, r1
    mov #0x0, r0
    mov.l .L_pool_060477D0, r2
.L_060477BA:
    mov.l r0, @-r1
    mov.l r0, @-r1
    mov.l r0, @-r1
    dt r2
    bf/s .L_060477BA
    mov.l r0, @-r1
    rts
    nop
.L_wpool_060477CA:
    .2byte 0x0000
    .balign 4
.L_pool_060477CC:
    .4byte BUCKET_FLAGS
.L_pool_060477D0:
    .4byte 0x00000500
