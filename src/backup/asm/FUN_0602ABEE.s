/* FUN_0602ABEE: CCE's 0602ABEE-0602ACA3
 * Nothing in the program leads here. */
    .global FUN_0602ABEE
FUN_0602ABEE:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_colour_cycles_0602AC9C, r4
    mov.w .L_wpool_0602AC6C, r9
    mov r4, r14
    mov.l .L_pool_0602AC88, r10
    add r4, r9
    mov.l .L_unused_make_gradient_0602ACA0, r11
    add #0x3C, r14
    mov.l .L_pool_0602AC84, r12
    cmp/hs r9, r14
    bt/s .L_0602AC54
    mov #0x2, r13
.L_0602AC14:
    mov r13, r8
    mov r10, r0
    mov.w @(r0, r13), r7
    mov r14, r5
    mov r12, r0
    mov.w @(r0, r8), r6
    jsr @r11
    mov #0xF, r4
    add #0x3C, r14
    add #0x2, r13
    mov r13, r8
    mov r10, r0
    mov.w @(r0, r13), r7
    mov r14, r5
    mov r12, r0
    mov.w @(r0, r8), r6
    jsr @r11
    mov #0xF, r4
    add #0x3C, r14
    add #0x2, r13
    mov r13, r8
    mov r10, r0
    mov.w @(r0, r13), r7
    mov r14, r5
    mov r12, r0
    mov.w @(r0, r8), r6
    jsr @r11
    mov #0xF, r4
    add #0x3C, r14
    cmp/hs r9, r14
    bf/s .L_0602AC14
    add #0x2, r13
.L_0602AC54:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602AC66:
    .2byte 0x0200
.L_wpool_0602AC68:
    .2byte 0x0100
.L_wpool_0602AC6A:
    .2byte 0x0300
.L_wpool_0602AC6C:
    .2byte 0x3C00
    .2byte 0xFFFF
    .balign 4
.L_pool_0602AC70:
    .4byte CHARS_BACK
.L_pool_0602AC74:
    .4byte MAP_NBG0
.L_fill_map_char_0602AC78:
    .4byte fill_map_char
.L_pool_0602AC7C:
    .4byte MAP_NBG0_RIGHT
.L_load_colours_0602AC80:
    .4byte load_colours
.L_pool_0602AC84:
    .4byte MES_BG_COLOURS_2
.L_pool_0602AC88:
    .4byte MES_BG_COLOURS_1
.L_colour_cycle_place_0602AC8C:
    .4byte colour_cycle_place
.L_colour_cycle_speed_0602AC90:
    .4byte colour_cycle_speed
.L_colour_cycles_1_0602AC94:
    .4byte colour_cycles_1
.L_unused_set_cycled_colour_0602AC98:
    .4byte unused_set_cycled_colour
.L_colour_cycles_0602AC9C:
    .4byte colour_cycles
.L_unused_make_gradient_0602ACA0:
    .4byte unused_make_gradient
