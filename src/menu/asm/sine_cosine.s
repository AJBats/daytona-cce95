/* sine_cosine: CCE's 0603AA34-0603AA4B
 * The same code as the race program's sine_cosine.
 * Nothing in the program leads here. */
    .global sine_cosine
sine_cosine:
    mov.l .L_pool_0603AA94, r0
    add #0x8, r5
    and r0, r5
    mov.l .L_DAT_0603B020_0603AA98, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r5
    mov.w @r0+, r6
    shll2 r5
    shll2 r6
    rts
    neg r5, r0
