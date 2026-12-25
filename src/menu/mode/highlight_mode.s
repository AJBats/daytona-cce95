/* highlight_mode: CCE's 0602A6E4-0602A77B
 * Draws the menu of six again with item r4's lit picture over it on NBG2. */
    .global highlight_mode
highlight_mode:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r13
    sts.l pr, @-r15
    exts.b r13, r0
    cmp/eq #0x0, r0
    bt .L_0602A70C
    cmp/eq #0x1, r0
    bt .L_0602A712
    cmp/eq #0x2, r0
    bt .L_0602A718
    cmp/eq #0x3, r0
    bt .L_0602A71E
    cmp/eq #0x4, r0
    bt .L_0602A724
    cmp/eq #0x5, r0
    bt .L_0602A72A
    bra .L_0602A72C
    nop
.L_0602A70C:
    mov.l .L_pool_0602A7C8, r14
    bra .L_0602A72C
    nop
.L_0602A712:
    mov.l .L_pool_0602A7CC, r14
    bra .L_0602A72C
    nop
.L_0602A718:
    mov.l .L_pool_0602A7D0, r14
    bra .L_0602A72C
    nop
.L_0602A71E:
    mov.l .L_pool_0602A7D4, r14
    bra .L_0602A72C
    nop
.L_0602A724:
    mov.l .L_pool_0602A7D8, r14
    bra .L_0602A72C
    nop
.L_0602A72A:
    mov.l .L_pool_0602A7DC, r14
.L_0602A72C:
    bsr draw_modes
    nop
    mov.l .L_pool_0602A7E0, r4
    mov.l .L_fill_map_palette_0602A7E4, r2
    jsr @r2
    mov #0x20, r5
    mov.l .L_pool_0602A7E8, r4
    mov.l .L_fill_map_palette_0602A7E4, r3
    jsr @r3
    mov #0x20, r5
    mov.l .L_pool_0602A7EC, r3
    exts.b r13, r12
    mov.l .L_mode_pictures_0602A7F0, r1
    mov #0x20, r2
    mov.l .L_pool_0602A7E0, r5
    shll2 r12
    mov.l r2, @-r15
    add r1, r12
    mov.l r3, @-r15
    mov.b @(3, r12), r0
    mov.l .L_draw_picture_0602A7F4, r3
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(2, r12), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r12), r0
    extu.b r0, r7
    mov.b @r12, r6
    extu.b r6, r6
    add #0x1, r6
    jsr @r3
    mov r14, r4
    add #0x10, r15
    lds.l @r15+, pr
    mov r13, r4
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra cover_mode
    mov.l @r15+, r14
