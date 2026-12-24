/* write_empty_ghosts: CCE's 06034E5E-06034E7F
 * Marks all five courses' ghosts as none and writes the file. */
    .global write_empty_ghosts
write_empty_ghosts:
    mov #0x0, r4
    mov.l .L_pool_06034F2C, r3
    sts.l pr, @-r15
    mov.l r4, @r3
    mov.l .L_pool_06034F30, r2
    mov.l .L_pool_06034F34, r1
    mov.l r4, @r2
    mov.l r4, @r1
    mov.l .L_pool_06034F38, r3
    mov.l .L_pool_06034F3C, r2
    mov.l r4, @r3
    mov.l .L_pack_ghost_06034F40, r1
    jsr @r1
    mov.l r4, @r2
    mov.l .L_write_ghost_06034F44, r3
    jmp @r3
    lds.l @r15+, pr
