/* clear_records_list: CCE's 06034724-06034775
 * Clears the list. */
    .global clear_records_list
clear_records_list:
    mov.l r14, @-r15
    mov #0x27, r7
    mov.l .L_pool_06034878, r3
    mov #0x2B, r6
    mov.l r13, @-r15
    mov #0x50, r14
    sts.l pr, @-r15
    mov #0x1C, r5
    mov.l .L_clear_box_06034874, r13
    mov.l r14, @-r15
    mov.l r3, @-r15
    jsr @r13
    mov r5, r4
    mov #0x34, r7
    mov.l r14, @-r15
    mov #0x3F, r6
    mov.l .L_pool_06034878, r2
    mov #0x18, r5
    mov.l r2, @-r15
    jsr @r13
    mov #0x2C, r4
    mov #0x34, r7
    mov.l r14, @-r15
    mov #0x1E, r6
    mov.l .L_pool_0603487C, r3
    mov #0x18, r5
    mov.l r3, @-r15
    jsr @r13
    mov #0x0, r4
    add #0x18, r15
    mov.l .L_pool_06034880, r4
    mov.l .L_fill_map_palette_06034884, r2
    jsr @r2
    mov r14, r5
    mov.l .L_pool_06034888, r4
    mov r14, r5
    lds.l @r15+, pr
    mov.l @r15+, r13
    mov.l .L_fill_map_palette_06034884, r3
    jmp @r3
    mov.l @r15+, r14
