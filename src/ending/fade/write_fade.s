/* write_fade: CCE's 060283D6-060283EB
 * VBlank routine: writes the colour offset for red, green and blue. */
    .global write_fade
write_fade:
    mov.l .L_fade_level_06028420, r4
    mov.l .L_pool_06028430, r2
    mov.w @r4, r3
    mov.l .L_pool_06028434, r0
    mov.w r3, @r2
    mov.w @r4, r1
    mov.w r1, @r0
    mov.w @r4, r3
    mov.l .L_pool_06028438, r1
    rts
    mov.w r3, @r1
