/* draw_logo_again: CCE's 060286EC-06028717
 * Puts the picture at 00231A84 of the logo file on the screen: the first one when the logos come
 * after the attract. */
    .global draw_logo_again
draw_logo_again:
    sts.l pr, @-r15
    mov.l .L_pool_060287F4, r3
    mov.l .L_pool_060287F8, r5
    mov.l .L_pool_060287FC, r4
    mov.l .L_copy_bytes_06028800, r2
    jsr @r2
    mov.l @r3, r6
    mov.w .L_wpool_060287EE, r3
    mov.l .L_pool_060287F8, r7
    mov.l .L_pool_06028804, r6
    mov.l .L_pool_06028808, r5
    mov.l .L_pool_0602880C, r4
    mov.l .L_put_full_map_06028810, r2
    jsr @r2
    mov.l r3, @-r15
    add #0x4, r15
    mov.w .L_wpool_060287F0, r6
    mov.w .L_wpool_060287EE, r5
    mov.l .L_pool_06028814, r4
    mov.l .L_load_colours_06028818, r3
    jmp @r3
    lds.l @r15+, pr
