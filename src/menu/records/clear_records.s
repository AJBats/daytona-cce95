/* clear_records: CCE's 06034676-06034723
 * Clears the list and the course picture. */
    .global clear_records
clear_records:
    mov #0x34, r7
    mov.l .L_clear_box_06034704, r2
    mov #0x3F, r6
    mov.l r14, @-r15
    mov #0x13, r5
    mov.l .L_pool_060346F8, r3
    mov #0x50, r14
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l r3, @-r15
    jsr @r2
    mov #0x0, r4
    mov #0x34, r7
    mov.l .L_clear_box_06034704, r2
    mov #0x1E, r6
    mov.l r14, @-r15
    mov #0x13, r5
    mov.l .L_pool_06034708, r3
    mov.l r3, @-r15
    jsr @r2
    mov #0x0, r4
    mov.l .L_pool_0603470C, r4
    add #0x10, r15
    mov.l .L_fill_map_palette_06034710, r3
    jsr @r3
    mov r14, r5
    mov.l .L_pool_06034714, r4
    mov.l .L_fill_map_palette_06034710, r2
    jsr @r2
    mov r14, r5
    mov.w .L_wpool_060346C0, r6
    mov.l .L_pool_06034718, r5
    mov.l .L_pool_0603471C, r4
    lds.l @r15+, pr
    mov.l .L_fill_map_char_06034720, r3
    jmp @r3
    mov.l @r15+, r14
.L_wpool_060346C0:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_pool_060346C4:
    .4byte REC_DESERT_PICTURE_SIZE
.L_pool_060346C8:
    .4byte REC_DESERT_PICTURE_CHARS
.L_pool_060346CC:
    .4byte REC_DESERT_PICTURE_MAP
.L_pool_060346D0:
    .4byte REC_SEA_SIDE_PICTURE_SIZE
.L_pool_060346D4:
    .4byte REC_SEA_SIDE_PICTURE_CHARS
.L_pool_060346D8:
    .4byte REC_SEA_SIDE_PICTURE_MAP
.L_load_records_060346DC:
    .4byte load_records
.L_DAT_0603FD24_060346E0:
    .4byte DAT_0603FD24
.L_pool_060346E4:
    .4byte SHARED_NEW_RECORD
.L_DAT_0603FD30_060346E8:
    .4byte DAT_0603FD30
.L_pool_060346EC:
    .4byte SHARED_NEW_LAP
.L_clock_seconds_unused_060346F0:
    .4byte clock_seconds_unused
.L_rank_last_race_060346F4:
    .4byte rank_last_race
.L_pool_060346F8:
    .4byte MAP_NBG2
.L_draw_two_digits_060346FC:
    .4byte draw_two_digits
.L_draw_two_digits_spaced_06034700:
    .4byte draw_two_digits_spaced
.L_clear_box_06034704:
    .4byte clear_box
.L_pool_06034708:
    .4byte MAP_NBG2_RIGHT
.L_pool_0603470C:
    .4byte MAP_NBG3
.L_fill_map_palette_06034710:
    .4byte fill_map_palette
.L_pool_06034714:
    .4byte MAP_NBG3_RIGHT
.L_pool_06034718:
    .4byte CHARS_PICTURE
.L_pool_0603471C:
    .4byte MAP_NBG1
.L_fill_map_char_06034720:
    .4byte fill_map_char
