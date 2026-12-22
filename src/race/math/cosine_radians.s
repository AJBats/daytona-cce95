/* cosine_radians: CCE's 06047D34-06047D4F
 * cosine of r4 in radians (16.16): scales it to 65536 to the turn and falls into cosine. The name
 * is a guess. */
    .global cosine_radians
cosine_radians:
    mov.l .L_pool_06047DAC, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
    /* cosine (CCE's 06047D3C): r0 = cos(r4), 16.16; r4 = an angle, 65536 to the turn. */
    .global cosine
cosine:
xref_06047D3C:
    mov.l .L_pool_06047DB0, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_pool_06047DB8, r0
    shlr2 r4
xref_06047D46:
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
