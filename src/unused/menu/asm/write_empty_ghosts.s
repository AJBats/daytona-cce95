/* write_empty_ghosts: CCE's 06037A02-06037A23
 * The same code as the backup program's write_empty_ghosts.
 * Nothing in the program leads here. */
    .global write_empty_ghosts
write_empty_ghosts:
    mov #0x0, r4
    mov.l .L_pool_06037AD0, r3
    sts.l pr, @-r15
    mov.l r4, @r3
    mov.l .L_pool_06037AD4, r2
    mov.l .L_pool_06037AD8, r1
    mov.l r4, @r2
    mov.l r4, @r1
    mov.l .L_pool_06037ADC, r3
    mov.l .L_pool_06037AE0, r2
    mov.l r4, @r3
    mov.l .L_pack_ghost_06037AE4, r1
    jsr @r1
    mov.l r4, @r2
    mov.l .L_write_ghost_06037AE8, r3
    jmp @r3
    lds.l @r15+, pr
