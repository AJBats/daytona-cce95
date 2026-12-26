/* clear_buckets: CCE's 060477B4-060477D3
 * Empties both CPUs' depth buckets, and their notes behind them (bucket_scan.s). */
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
    mov.l .L_pool_before_notes, r2
    rts
    mov.l r1, @r2  /* not 0, which stops link_buckets */
.L_wpool_060477CA:
    .2byte 0x0000
    .balign 4
.L_pool_060477CC:
    .4byte BUCKET_NOTES + BUCKET_NOTES_SIZE
.L_pool_060477D0:
    .4byte (BUCKET_NOTES + BUCKET_NOTES_SIZE - BUCKETS) / 16
.L_pool_before_notes:
    .4byte BUCKET_NOTES - 4
