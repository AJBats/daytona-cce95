/* link_wait_glow: CCE's 0602DCDC-0602DD6B
 * VBlank routine: turns 14 colours of the waiting screen by its tick counter. */
    .global link_wait_glow
link_wait_glow:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x2, r13
    mov.l .L_link_glow_cycles_0602DD60, r4
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r14
    mov.l .L_link_flash_ticks_0602DD64, r11
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0602DD40, r9
    mov.l .L_set_cycled_colour_0602DD54, r10
    add r4, r9
    cmp/hs r9, r14
    bt/s .L_0602DD2E
    mov #0x3, r12
.L_0602DCFE:
    mov.l @r11, r1
    mov.l .L_pool_0602DD68, r2
    jsr @r2
    mov r12, r0
    mov r0, r7
    mov r14, r6
    mov #0x1A, r5
    jsr @r10
    mov r13, r4
    mov.l @r11, r1
    add #0x1, r13
    mov.l .L_pool_0602DD68, r3
    add #0x34, r14
    jsr @r3
    mov r12, r0
    mov r0, r7
    mov r14, r6
    mov #0x1A, r5
    jsr @r10
    mov r13, r4
    add #0x34, r14
    cmp/hs r9, r14
    bf/s .L_0602DCFE
    add #0x1, r13
.L_0602DD2E:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602DD3E:
    .2byte 0x0188
.L_wpool_0602DD40:
    .2byte 0x02D8
    .2byte 0xFFFF
    .balign 4
.L_pool_0602DD44:
    .4byte 0x25E60000
.L_clear_box_0602DD48:
    .4byte clear_box
.L_draw_link_number_0602DD4C:
    .4byte draw_link_number
.L_link_flash_cycles_0602DD50:
    .4byte link_flash_cycles
.L_set_cycled_colour_0602DD54:
    .4byte set_cycled_colour
.L_select_countdown_0602DD58:
    .4byte select_countdown
.L_pool_0602DD5C:
    .4byte main_divide_long
.L_link_glow_cycles_0602DD60:
    .4byte link_glow_cycles
.L_link_flash_ticks_0602DD64:
    .4byte link_flash_ticks
.L_pool_0602DD68:
    .4byte main_divide_unsigned
