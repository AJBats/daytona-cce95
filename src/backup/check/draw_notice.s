/* draw_notice: CCE's 06028744-0602876F
 * Puts the picture at 00220000 of the logo file on the screen, the trademark notice. */
    .global draw_notice
draw_notice:
    sts.l pr, @-r15
    mov.l .L_pool_0602882C, r3
    mov.l .L_pool_060287F8, r5
    mov.l .L_pool_06028830, r4
    mov.l .L_copy_bytes_06028800, r2
    jsr @r2
    mov.l @r3, r6
    mov.w .L_wpool_060287EE, r3
    mov.l .L_pool_060287F8, r7
    mov.l .L_pool_06028804, r6
    mov.l .L_pool_06028808, r5
    mov.l .L_pool_06028834, r4
    mov.l .L_put_full_map_06028810, r2
    jsr @r2
    mov.l r3, @-r15
    add #0x4, r15
    mov.w .L_wpool_060287F0, r6
    mov.w .L_wpool_060287EE, r5
    mov.l .L_pool_06028838, r4
    mov.l .L_load_colours_06028818, r3
    jmp @r3
    lds.l @r15+, pr
