/* link_error_step: CCE's 06028864-06028A3D
 * A link error at the start: fades out, shows the picture for link_error 1 to 3, waits for a button
 * or 900 ticks, fades out and leaves the game. */
    .global link_error_step
link_error_step:
    mov.l r14, @-r15
    mov #0x55, r5
    mov.l .L_error_ticks_06028980, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_error_state_06028984, r12
    mov.l .L_state_ticks_06028988, r13
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt/s .L_060288A0
    mov #0x0, r14
    cmp/eq #0x1, r0
    bt .L_060288AC
    cmp/eq #0x2, r0
    bt .L_0602896A
    cmp/eq #0x3, r0
    bf .L_06028894
    bra .L_060289E8
    nop
.L_06028894:
    cmp/eq #0x4, r0
    bf .L_0602889C
    bra .L_06028A0A
    nop
.L_0602889C:
    bra .L_06028A2C
    nop
.L_060288A0:
    mov.l .L_start_fade_out_0602898C, r3
    jsr @r3
    mov.w r14, @r13
    mov #0x1, r2
    bra .L_06028A2C
    mov.b r2, @r12
.L_060288AC:
    mov.w @r13, r1
    add #0x1, r1
    mov.w r1, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/gt r5, r3
    bt .L_060288BE
    bra .L_06028A2C
    nop
.L_060288BE:
    mov #0x4, r1
    mov.l .L_pool_06028998, r0
    mov.l .L_pool_06028990, r3
    mov.l .L_pool_06028994, r2
    mov.w r3, @r2
    mov.l .L_clear_nbg2_0602899C, r3
    jsr @r3
    mov.w r1, @r0
    mov.l .L_copy_bytes_060289A0, r8
    mov.l .L_pool_060289A4, r10
    mov.l .L_pool_060289A8, r11
    mov.l .L_pool_060289AC, r2
    mov.w @r2, r0
    cmp/eq #0x1, r0
    bt/s .L_060288EA
    mov #0x1C, r9
    cmp/eq #0x2, r0
    bt .L_06028908
    cmp/eq #0x3, r0
    bt .L_06028926
    bra .L_0602894A
    nop
.L_060288EA:
    mov.l .L_pool_060289B0, r3
    mov.l .L_pool_060289B4, r4
    mov.l @r3, r6
    jsr @r8
    mov r11, r5
    mov.l r14, @-r15
    mov #0x2C, r2
    mov.l .L_pool_060289B8, r4
    mov r14, r7
    mov.l r11, @-r15
    mov r14, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06028942
    mov r10, r5
.L_06028908:
    mov.l .L_pool_060289BC, r3
    mov.l @r3, r6
    mov.l .L_pool_060289C0, r4
    jsr @r8
    mov r11, r5
    mov #0x2C, r2
    mov.l .L_pool_060289C4, r4
    mov r14, r7
    mov.l r14, @-r15
    mov r14, r6
    mov.l r11, @-r15
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06028942
    mov r10, r5
.L_06028926:
    mov.l .L_pool_060289C8, r3
    mov.l .L_pool_060289CC, r4
    mov.l @r3, r6
    jsr @r8
    mov r11, r5
    mov.l r14, @-r15
    mov #0x2C, r2
    mov.l .L_pool_060289D0, r4
    mov r14, r7
    mov.l r11, @-r15
    mov r14, r6
    mov.l r9, @-r15
    mov r10, r5
    mov.l r2, @-r15
.L_06028942:
    mov.l .L_draw_picture_060289D4, r3
    jsr @r3
    nop
    add #0x10, r15
.L_0602894A:
    mov #0x10, r6
    mov.l .L_pool_060289D8, r4
    mov.l .L_load_colours_060289DC, r3
    jsr @r3
    mov #0x0, r5
    mov.l .L_start_fade_in_060289E0, r2
    jsr @r2
    mov.w r14, @r13
    mov #0x0, r6
    mov.l .L_pool_060289E4, r3
    mov r6, r5
    jsr @r3
    mov r6, r4
    mov #0x2, r2
    bra .L_06028A2C
    mov.b r2, @r12
.L_0602896A:
    mov.w @r13, r1
    add #0x1, r1
    mov.w r1, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/gt r5, r3
    bf .L_06028A2C
    mov.l r14, @r4
    mov #0x3, r3
    bra .L_06028A2C
    mov.b r3, @r12
    .balign 4
.L_error_ticks_06028980:
    .4byte error_ticks
.L_error_state_06028984:
    .4byte error_state
.L_state_ticks_06028988:
    .4byte state_ticks
.L_start_fade_out_0602898C:
    .4byte start_fade_out
.L_pool_06028990:
    .4byte 0x00008001
.L_pool_06028994:
    .4byte VDP2_TVMD
.L_pool_06028998:
    .4byte VDP2_BGON
.L_clear_nbg2_0602899C:
    .4byte clear_nbg2
.L_copy_bytes_060289A0:
    .4byte copy_bytes
.L_pool_060289A4:
    .4byte MAP_NBG2
.L_pool_060289A8:
    .4byte CHARS_TEXT
.L_pool_060289AC:
    .4byte main_link_error
.L_pool_060289B0:
    .4byte LOGO2_ERROR_1_SIZE
.L_pool_060289B4:
    .4byte LOGO2_ERROR_1_CHARS
.L_pool_060289B8:
    .4byte LOGO2_ERROR_1_MAP
.L_pool_060289BC:
    .4byte LOGO2_ERROR_2_SIZE
.L_pool_060289C0:
    .4byte LOGO2_ERROR_2_CHARS
.L_pool_060289C4:
    .4byte LOGO2_ERROR_2_MAP
.L_pool_060289C8:
    .4byte LOGO2_ERROR_3_SIZE
.L_pool_060289CC:
    .4byte LOGO2_ERROR_3_CHARS
.L_pool_060289D0:
    .4byte LOGO2_ERROR_3_MAP
.L_draw_picture_060289D4:
    .4byte draw_picture
.L_pool_060289D8:
    .4byte LOGO2_ERROR_COLOURS
.L_load_colours_060289DC:
    .4byte load_colours
.L_start_fade_in_060289E0:
    .4byte start_fade_in
.L_pool_060289E4:
    .4byte main_stop_sound
.L_060289E8:
    mov.l @r4, r1
    add #0x1, r1
    mov.l r1, @r4
    mov.l .L_pool_06028AC8, r3
    mov.w @(2, r3), r0
    tst r0, r0
    bf .L_060289FE
    mov.w .L_wpool_06028AC4, r2
    mov.l @r4, r1
    cmp/hi r2, r1
    bf .L_06028A2C
.L_060289FE:
    mov.l .L_start_fade_out_06028ACC, r3
    jsr @r3
    mov.w r14, @r13
    mov #0x4, r2
    bra .L_06028A2C
    mov.b r2, @r12
.L_06028A0A:
    mov.w @r13, r1
    add #0x1, r1
    mov.w r1, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/gt r5, r3
    bf .L_06028A2C
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l .L_pool_06028AD0, r3
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_06028A2C:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
