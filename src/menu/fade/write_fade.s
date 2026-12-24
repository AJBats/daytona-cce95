/* write_fade: CCE's 06034BA2-06034BB7
 * VBlank routine: writes the colour offset for red, green and blue. */
    .global write_fade
write_fade:
    mov.l .L_fade_level_06034BE4, r4
    mov.l .L_pool_06034BF4, r2
    mov.w @r4, r3
    mov.l .L_pool_06034BF8, r0
    mov.w r3, @r2
    mov.w @r4, r1
    mov.w r1, @r0
    mov.w @r4, r3
    mov.l .L_pool_06034BFC, r1
    rts
    mov.w r3, @r1
