/* print_hex: CCE's 060068B8-060069A1
 * Prints r4 as eight hex digits. */
    .global print_hex
print_hex:
    mov.l r14, @-r15
    mov #0x1C, r6
    mov.l r13, @-r15
    mov #0x9, r7
    mov.l .L_text_palette_06006974, r14
    mov #0x0, r13
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov #0x8, r11
.L_060068CC:
    mov.l .L_shift_right_0600697C, r3
    extu.b r6, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r12
    and r0, r12
    extu.b r12, r2
    cmp/gt r7, r2
    bt .L_060068E2
    bra .L_060068E4
    add #0x30, r12
.L_060068E2:
    add #0x37, r12
.L_060068E4:
    mov.w @r14, r2
    add #-0x4, r6
    mov.l .L_shift_right_0600697C, r3
    extu.b r12, r12
    add r2, r12
    add #0x1, r13
    mov.w r12, @r5
    extu.b r6, r1
    mov r4, r0
    jsr @r3
    add #0x2, r5
    mov #0xF, r12
    and r0, r12
    extu.b r12, r2
    cmp/gt r7, r2
    bt .L_06006908
    bra .L_0600690A
    add #0x30, r12
.L_06006908:
    add #0x37, r12
.L_0600690A:
    extu.b r12, r12
    mov.w @r14, r2
    add #-0x4, r6
    mov.l .L_shift_right_0600697C, r3
    add #0x1, r13
    add r2, r12
    extu.b r6, r1
    mov.w r12, @r5
    mov r4, r0
    jsr @r3
    add #0x2, r5
    mov #0xF, r12
    and r0, r12
    extu.b r12, r2
    cmp/gt r7, r2
    bt .L_0600692E
    bra .L_06006930
    add #0x30, r12
.L_0600692E:
    add #0x37, r12
.L_06006930:
    mov.w @r14, r2
    add #-0x4, r6
    mov.l .L_shift_right_0600697C, r3
    extu.b r12, r12
    add r2, r12
    add #0x1, r13
    mov.w r12, @r5
    extu.b r6, r1
    mov r4, r0
    jsr @r3
    add #0x2, r5
    mov #0xF, r12
    and r0, r12
    extu.b r12, r2
    cmp/gt r7, r2
    bt .L_06006980
    bra .L_06006982
    add #0x30, r12
.L_wpool_06006954:
    .2byte 0x0400
.L_wpool_06006956:
    .2byte 0x0BE0
    .balign 4
.L_pool_06006958:
    .4byte 0x00008000
.L_pool_0600695C:
    .4byte COLOUR_RAM + 0x2
.L_pool_06006960:
    .4byte 0x0000E739
.L_pool_06006964:
    .4byte COLOUR_RAM + 0x4
.L_pool_06006968:
    .4byte VDP2_VRAM + 0x5F000
.L_font_bits_0600696C:
    .4byte font_bits
.L_pool_06006970:
    .4byte 0x0001FFFF
.L_text_palette_06006974:
    .4byte text_palette
.L_pool_06006978:
    .4byte MAP_NBG1
.L_shift_right_0600697C:
    .4byte shift_right
.L_06006980:
    add #0x37, r12
.L_06006982:
    extu.b r12, r12
    mov.w @r14, r2
    add #-0x4, r6
    add r2, r12
    add #0x1, r13
    mov.w r12, @r5
    extu.w r13, r3
    cmp/ge r11, r3
    bf/s .L_060068CC
    add #0x2, r5
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
