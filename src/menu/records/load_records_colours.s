/* load_records_colours: CCE's 060348AC-06034933
 * Loads the letters and the palettes of the records screen. */
    .global load_records_colours
load_records_colours:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06034904, r3
    mov.l .L_pool_06034908, r5
    mov.l .L_pool_0603490C, r4
    mov.l .L_copy_bytes_06034910, r2
    jsr @r2
    mov.l @r3, r6
    mov.l .L_load_colours_06034914, r14
    mov #0x10, r6
    mov.l .L_pool_06034918, r4
    jsr @r14
    mov #0x0, r5
    mov #0x10, r6
    mov.l .L_pool_0603491C, r4
    jsr @r14
    mov #0x50, r5
    mov #0x10, r6
    mov.l .L_pool_06034920, r4
    jsr @r14
    mov #0x60, r5
    mov #0x10, r6
    mov.l .L_pool_06034924, r4
    jsr @r14
    mov #0x70, r5
    mov #0x10, r6
    mov.l .L_pool_06034928, r4
    mov r6, r5
    jsr @r14
    add #0x70, r5
    mov.w .L_wpool_060348FE, r5
    mov.l .L_pool_0603492C, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06034900, r5
    mov.l .L_pool_06034930, r4
    jsr @r14
    mov #0x10, r6
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_060348FE:
    .2byte 0x00E0
.L_wpool_06034900:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_pool_06034904:
    .4byte REC_CHARS_SIZE
.L_pool_06034908:
    .4byte CHARS_TEXT
.L_pool_0603490C:
    .4byte REC_CHARS
.L_copy_bytes_06034910:
    .4byte copy_bytes
.L_load_colours_06034914:
    .4byte load_colours
.L_pool_06034918:
    .4byte REC_COLOURS_4
.L_pool_0603491C:
    .4byte REC_COLOURS_0
.L_pool_06034920:
    .4byte REC_COLOURS_1
.L_pool_06034924:
    .4byte REC_COLOURS_2
.L_pool_06034928:
    .4byte REC_COLOURS_3
.L_pool_0603492C:
    .4byte REC_COLOURS_6
.L_pool_06034930:
    .4byte REC_COLOURS_7
