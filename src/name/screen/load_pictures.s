/* load_pictures: CCE's 060288B8-060289DB
 * Loads the letters, words, map and colours of the name entry's screens from NAMED.BIN to VDP2. */
    .global load_pictures
load_pictures:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_setup_vdp2_06028970, r3
    jsr @r3
    nop
    mov.l .L_pool_06028974, r2
    mov.l .L_pool_06028978, r5
    mov.l .L_pool_0602897C, r4
    mov.l .L_copy_bytes_06028980, r3
    jsr @r3
    mov.l @r2, r6
    mov.l .L_load_colours_06028984, r14
    mov #0x10, r6
    mov.l .L_pool_06028988, r4
    jsr @r14
    mov r6, r5
    mov #0x10, r6
    mov.l .L_pool_0602898C, r4
    jsr @r14
    mov #0x20, r5
    mov.w .L_wpool_06028962, r5
    mov.l .L_pool_06028990, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06028964, r5
    mov.l .L_pool_06028994, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06028966, r5
    mov.l .L_pool_06028998, r4
    jsr @r14
    mov #0x10, r6
    mov.w .L_wpool_06028968, r5
    mov.l .L_pool_0602899C, r4
    jsr @r14
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_060289A0, r4
    jsr @r14
    mov #0x30, r5
    mov #0x10, r6
    mov.l .L_pool_060289A4, r4
    jsr @r14
    mov #0x50, r5
    mov #0x10, r6
    mov.l .L_pool_060289A8, r4
    jsr @r14
    mov #0x60, r5
    mov #0x10, r6
    mov.l .L_pool_060289AC, r4
    jsr @r14
    mov #0x70, r5
    mov.l .L_pool_060289B0, r2
    mov.l .L_pool_060289B4, r5
    mov.l .L_pool_060289B8, r4
    mov.l .L_copy_bytes_06028980, r3
    jsr @r3
    mov.l @r2, r6
    mov.w .L_wpool_0602896A, r13
    mov.l .L_pool_060289B4, r7
    mov.l .L_pool_060289BC, r6
    mov.l .L_pool_060289C0, r5
    mov.l .L_pool_060289C4, r4
    mov.l .L_put_full_map_060289C8, r2
    jsr @r2
    mov.l r13, @-r15
    add #0x4, r15
    mov.l .L_pool_060289CC, r4
    mov r13, r6
    jsr @r14
    mov r13, r5
    mov.w .L_wpool_0602896C, r5
    mov.l .L_pool_060289D0, r4
    jsr @r14
    mov r13, r6
    mov.l .L_pool_060289D4, r4
    mov #0x10, r6
    jsr @r14
    mov #0x0, r5
    lds.l @r15+, pr
    mov.l @r15+, r13
    mov.l .L_clear_nbg3_060289D8, r3
    jmp @r3
    mov.l @r15+, r14
.L_wpool_06028962:
    .2byte 0x00A0
.L_wpool_06028964:
    .2byte 0x00B0
.L_wpool_06028966:
    .2byte 0x00C0
.L_wpool_06028968:
    .2byte 0x00D0
.L_wpool_0602896A:
    .2byte 0x0100
.L_wpool_0602896C:
    .2byte 0x0300
    .2byte 0xFFFF
    .balign 4
.L_setup_vdp2_06028970:
    .4byte setup_vdp2
.L_pool_06028974:
    .4byte 0x0026956C
.L_pool_06028978:
    .4byte 0x25E00000
.L_pool_0602897C:
    .4byte 0x0025F7EC
.L_copy_bytes_06028980:
    .4byte copy_bytes
.L_load_colours_06028984:
    .4byte load_colours
.L_pool_06028988:
    .4byte 0x0026A34A
.L_pool_0602898C:
    .4byte 0x0026A36A
.L_pool_06028990:
    .4byte 0x0026A42A
.L_pool_06028994:
    .4byte 0x0026A44A
.L_pool_06028998:
    .4byte 0x0026A46A
.L_pool_0602899C:
    .4byte 0x0026A48A
.L_pool_060289A0:
    .4byte 0x0026A3AA
.L_pool_060289A4:
    .4byte 0x0026A3CA
.L_pool_060289A8:
    .4byte 0x0026A40A
.L_pool_060289AC:
    .4byte 0x0026A38A
.L_pool_060289B0:
    .4byte 0x00275EEC
.L_pool_060289B4:
    .4byte 0x25E20000
.L_pool_060289B8:
    .4byte 0x0026A4AC
.L_pool_060289BC:
    .4byte 0x25E66000
.L_pool_060289C0:
    .4byte 0x25E64000
.L_pool_060289C4:
    .4byte 0x00275EF0
.L_put_full_map_060289C8:
    .4byte put_full_map
.L_pool_060289CC:
    .4byte 0x00278570
.L_pool_060289D0:
    .4byte 0x0025F5EC
.L_pool_060289D4:
    .4byte 0x0026A3EA
.L_clear_nbg3_060289D8:
    .4byte clear_nbg3
