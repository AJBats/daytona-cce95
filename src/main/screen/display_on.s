/* display_on: CCE's 060062C0-060062CB
 * Turns the VDP2's picture on. */
    .global display_on
display_on:
    mov.l .L_pool_060062E8, r4
    mov.l .L_pool_060062EC, r3
    mov.w @r4, r2
    or r3, r2
    rts
    mov.w r2, @r4
