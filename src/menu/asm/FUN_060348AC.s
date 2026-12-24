/* FUN_060348AC: CCE's 060348AC-06034933 */
    .global FUN_060348AC
FUN_060348AC:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06034904, r3
    mov.l .L_pool_06034908, r5
    mov.l .L_pool_0603490C, r4
    mov.l .L_FUN_06028D46_06034910, r2
    jsr @r2
    mov.l @r3, r6
    mov.l .L_FUN_06028808_06034914, r14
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
    .4byte 0x0026FC44
.L_pool_06034908:
    .4byte 0x25E00000
.L_pool_0603490C:
    .4byte 0x00264984
.L_FUN_06028D46_06034910:
    .4byte FUN_06028D46
.L_FUN_06028808_06034914:
    .4byte FUN_06028808
.L_pool_06034918:
    .4byte 0x002709FE
.L_pool_0603491C:
    .4byte 0x0027097E
.L_pool_06034920:
    .4byte 0x0027099E
.L_pool_06034924:
    .4byte 0x002709BE
.L_pool_06034928:
    .4byte 0x002709DE
.L_pool_0603492C:
    .4byte 0x00270A3E
.L_pool_06034930:
    .4byte 0x00270A5E
