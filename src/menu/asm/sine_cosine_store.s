/* sine_cosine_store: CCE's 0603AA4C-0603AA67
 * The same code as the race program's sine_cosine_store.
 * Nothing in the program leads here. */
    .global sine_cosine_store
sine_cosine_store:
    mov.l .L_pool_0603AA94, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_0603B020_0603AA98, r0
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
