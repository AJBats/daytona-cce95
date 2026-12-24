/* show_link_error: CCE's 06028DD8-06028E4D
 * Clears the screen and shows the picture for link error r4 (1 to 3). */
    .global show_link_error
show_link_error:
    mov.l r14, @-r15
    mov #0x1, r2
    mov.l .L_pool_06028ED4, r1
    mov #0x4, r0
    mov.l .L_link_error_pictures_06028ED0, r3
    exts.w r4, r14
    mov.l r13, @-r15
    add #-0x1, r14
    sts.l pr, @-r15
    mov #0x0, r13
    add #-0x4, r15
    shll2 r14
    mov.w r2, @r1
    shll2 r14
    mov.l .L_pool_06028ED8, r2
    add r3, r14
    mov.w r0, @r2
    mov.l .L_pool_06028EDC, r3
    bsr clear_cars_map
    mov.w r13, @r3
    mov.l @(12, r14), r6
    mov.l .L_pool_06028EE0, r5
    mov.l .L_copy_to_vram_06028EE4, r3
    jsr @r3
    mov.l @r14, r4
    mov r13, r6
    mov.w .L_wpool_06028EC6, r2
    mov r13, r5
    mov.l .L_pool_06028EE0, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.w @(10, r14), r0
    mov.l .L_pool_06028EE8, r3
    extu.w r0, r0
    mov.l .L_put_box_06028EEC, r2
    mov.l r0, @-r15
    mov.w @(8, r14), r0
    extu.w r0, r0
    mov.l r0, @(12, r15)
    mov r0, r7
    mov.l r0, @-r15
    mov.l r13, @-r15
    mov.l r13, @-r15
    mov.l r3, @-r15
    jsr @r2
    mov.l @(4, r14), r4
    mov.w .L_wpool_06028EC6, r5
    mov.l .L_DAT_06099DD0_06028EF0, r4
    mov.l .L_load_colours_06028EF4, r3
    jsr @r3
    mov #0x10, r6
    mov.l .L_pool_06028EF8, r2
    mov.l .L_pool_06028ED4, r3
    mov.w r2, @r3
    add #0x20, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
