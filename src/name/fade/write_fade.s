/* write_fade: CCE's 0602E0C6-0602E0DB
 * VBlank routine: writes the colour offset for red, green and blue. */
    .global write_fade
write_fade:
    mov.l .L_fade_level_0602E108, r4
    mov.l .L_pool_0602E118, r2
    mov.w @r4, r3
    mov.l .L_pool_0602E11C, r0
    mov.w r3, @r2
    mov.w @r4, r1
    mov.w r1, @r0
    mov.w @r4, r3
    mov.l .L_pool_0602E120, r1
    rts
    mov.w r3, @r1
