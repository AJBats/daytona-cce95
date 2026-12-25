/* unused_sine_cosine_store: CCE's 0602D184-0602D19F
 * The sine and cosine of r4, 65536 to the turn, to r5 and r6. */
    .global unused_sine_cosine_store
unused_sine_cosine_store:
    mov.l .L_pool_0602D1CC, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_sine_table_0602D1D0, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r1
    mov.w @r0+, r2
    shll2 r1
    shll2 r2
    mov.l r1, @r5
    rts
    mov.l r2, @r6
    nop
