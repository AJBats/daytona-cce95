/* clear_buckets: CCE's 060358A8-060358C7
 * Empties both CPUs' depth buckets. */
    .global clear_buckets
clear_buckets:
    mov.l .L_pool_060358C0, r1
    mov #0x0, r0
    mov.l .L_pool_060358C4, r2
.L_060358AE:
    mov.l r0, @-r1
    mov.l r0, @-r1
    mov.l r0, @-r1
    dt r2
    bf/s .L_060358AE
    mov.l r0, @-r1
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_060358C0:
    .4byte BUCKET_FLAGS
.L_pool_060358C4:
    .4byte 0x00000500
