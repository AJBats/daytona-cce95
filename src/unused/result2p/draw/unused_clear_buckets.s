/* unused_clear_buckets: CCE's 0602CBD0-0602CBEF
 * Empties both CPUs' depth buckets. */
    .global unused_clear_buckets
unused_clear_buckets:
    mov.l .L_DAT_06065000_0602CBE8, r1
    mov #0x0, r0
    mov.l .L_pool_0602CBEC, r2
.L_0602CBD6:
    mov.l r0, @-r1
    mov.l r0, @-r1
    mov.l r0, @-r1
    dt r2
    bf/s .L_0602CBD6
    mov.l r0, @-r1
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_DAT_06065000_0602CBE8:
    .4byte DAT_06065000
.L_pool_0602CBEC:
    .4byte 0x00000500
