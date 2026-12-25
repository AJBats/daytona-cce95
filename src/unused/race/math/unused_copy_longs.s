/* unused_copy_longs: CCE's 0603DEFC-0603DF27
 * Copies r6 bytes, a long at a time, from r5 to r4. Nothing calls it. */
    .global unused_copy_longs
unused_copy_longs:
    bra .L_0603DF06
    shlr2 r6
.L_0603DF00:
    mov.l @r5+, r3
    mov.l r3, @r4
    add #0x4, r4
.L_0603DF06:
    tst r6, r6
    bf/s .L_0603DF00
    add #-0x1, r6
    rts
    nop
.L_wpool_0603DF10:
    .2byte 0x0194
.L_wpool_0603DF12:
    .2byte 0x01BA
.L_wpool_0603DF14:
    .2byte 0x0095
.L_wpool_0603DF16:
    .2byte 0x01CA
    .balign 4
.L_matrix_identity_0603DF18:
    .4byte matrix_identity
.L_matrix_rotate_y_r5_0603DF1C:
    .4byte matrix_rotate_y_r5
.L_transform_point_at_call_0603DF20:
    .4byte transform_point_at_call
.L_pool_0603DF24:
    .4byte main_play_sound
