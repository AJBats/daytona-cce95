/* write_empty_ghosts: CCE's 0602E7F2-0602E813
 * The same code as the backup program's write_empty_ghosts.
 * Nothing in the program leads here. */
    .global write_empty_ghosts
write_empty_ghosts:
    mov #0x0, r4
    mov.l .L_pool_0602E8C0, r3
    sts.l pr, @-r15
    mov.l r4, @r3
    mov.l .L_pool_0602E8C4, r2
    mov.l .L_pool_0602E8C8, r1
    mov.l r4, @r2
    mov.l r4, @r1
    mov.l .L_pool_0602E8CC, r3
    mov.l .L_pool_0602E8D0, r2
    mov.l r4, @r3
    mov.l .L_pack_ghost_0602E8D4, r1
    jsr @r1
    mov.l r4, @r2
    mov.l .L_write_ghost_0602E8D8, r3
    jmp @r3
    lds.l @r15+, pr
