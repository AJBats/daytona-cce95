/* draw_mirror_mark: CCE's 0602EAE0-0602EB6B
 * Draws the 24 x 5 picture at 00284EFA, called when 002FD728 (mirrored) is 1 in the car select. The
 * name is a guess. */
    .global draw_mirror_mark
draw_mirror_mark:
    mov.l r14, @-r15
    mov #0x18, r14
    mov.l .L_pool_0602EB64, r4
    sts.l pr, @-r15
    mov.l .L_pool_0602EB68, r3
    mov.b @r3, r0
    cmp/eq #0x2, r0
    bt/s .L_0602EAF8
    mov r0, r5
    mov r5, r0
    cmp/eq #0x3, r0
    bf .L_0602EB0A
.L_0602EAF8:
    mov.l .L_pool_0602EB30, r2
    mov #0x5, r1
    mov #0x50, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r14, @-r15
    bra .L_0602EB1A
    mov r14, r7
.L_0602EB0A:
    mov #0x50, r3
    mov.l .L_pool_0602EB30, r2
    mov #0x5, r1
    mov.l r3, @-r15
    mov #0x1B, r7
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r14, @-r15
.L_0602EB1A:
    mov.l .L_pool_0602EB34, r5
    mov.l .L_draw_picture_0602EB3C, r3
    jsr @r3
    mov #0x8, r6
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0602EB2A:
    .2byte 0x00B0
.L_wpool_0602EB2C:
    .2byte 0x00A0
.L_wpool_0602EB2E:
    .2byte 0x00D0
    .balign 4
.L_pool_0602EB30:
    .4byte 0x25E00000
.L_pool_0602EB34:
    .4byte 0x25E60000
.L_pool_0602EB38:
    .4byte 0x0027C754
.L_draw_picture_0602EB3C:
    .4byte draw_picture
.L_pool_0602EB40:
    .4byte SHARED_COURSE
.L_menu_state_0602EB44:
    .4byte menu_state
.L_lit_cycle_place_0602EB48:
    .4byte lit_cycle_place
.L_lit_cycle_speed_0602EB4C:
    .4byte lit_cycle_speed
.L_rival_cycle_place_0602EB50:
    .4byte rival_cycle_place
.L_rival_cycle_speed_0602EB54:
    .4byte rival_cycle_speed
.L_set_cycled_colour_0602EB58:
    .4byte set_cycled_colour
.L_lit_cycles_0602EB5C:
    .4byte lit_cycles
.L_rival_cycles_0602EB60:
    .4byte rival_cycles
.L_pool_0602EB64:
    .4byte 0x00284EFA
.L_pool_0602EB68:
    .4byte SHARED_MODE
