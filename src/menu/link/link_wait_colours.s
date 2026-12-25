/* link_wait_colours: CCE's 0602D914-0602D99F
 * VBlank routine: turns the 16 colours of the waiting screen's picture. */
    .global link_wait_colours
link_wait_colours:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_link_wait_cycles_0602D994, r4
    mov r4, r14
    mov.w .L_wpool_0602D972, r10
    add #0x14, r14
    mov.l .L_set_cycled_colour_0602D998, r11
    add r4, r10
    mov.l .L_link_colour_ticks_0602D99C, r12
    cmp/hs r10, r14
    bt/s .L_0602D962
    mov #0x31, r13
.L_0602D934:
    mov.l @r12, r7
    mov r14, r6
    mov #0xA, r5
    jsr @r11
    mov r13, r4
    add #0x1, r13
    mov.l @r12, r7
    mov #0xA, r5
    add #0x14, r14
    mov r14, r6
    jsr @r11
    mov r13, r4
    mov.l @r12, r7
    mov #0xA, r5
    add #0x1, r13
    add #0x14, r14
    mov r14, r6
    jsr @r11
    mov r13, r4
    add #0x14, r14
    cmp/hs r10, r14
    bf/s .L_0602D934
    add #0x1, r13
.L_0602D962:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602D970:
    .2byte 0x0081
.L_wpool_0602D972:
    .2byte 0x0140
    .balign 4
.L_link_found_flash_0602D974:
    .4byte link_found_flash
.L_link_wait_colours_0602D978:
    .4byte link_wait_colours
.L_start_fade_out_0602D97C:
    .4byte start_fade_out
.L_link_close_0602D980:
    .4byte link_close
.L_pool_0602D984:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_select_state_0602D988:
    .4byte select_state
.L_link_wait_glow_0602D98C:
    .4byte link_wait_glow
.L_menu_state_0602D990:
    .4byte menu_state
.L_link_wait_cycles_0602D994:
    .4byte link_wait_cycles
.L_set_cycled_colour_0602D998:
    .4byte set_cycled_colour
.L_link_colour_ticks_0602D99C:
    .4byte link_colour_ticks
