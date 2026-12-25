/* draw_carried_wheel: CCE's 06043F24-0604405F
 * Draws a wheel a pit man carries. The name is a guess. */
    .global draw_carried_wheel
draw_carried_wheel:
    sts.l pr, @-r15
    mov.l r0, @-r15
    mov.l .L_matrix_push_copy_06043F58, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_06043F5C, r3
    jsr @r3
    mov.l @r15+, r5
    mov.w .L_wpool_06043F54, r5
    mov.l .L_in_view_06043F60, r3
    jsr @r3
    shll8 r5
    bf .L_06043F4E
    mov #-0x40, r0
    mov.l .L_matrix_rotate_z_06043F64, r3
    jsr @r3
    shll8 r0
    mov.l .L_pool_06043F68, r5
    mov.l .L_draw_model_06043F6C, r3
    jsr @r3
    mov.l @r5, r5
.L_06043F4E:
    lds.l @r15+, pr
    rts
    add #-0x30, r4
.L_wpool_06043F54:
    .2byte 0x0152
.L_wpool_06043F56:
    .2byte 0x0000
    .balign 4
.L_matrix_push_copy_06043F58:
    .4byte matrix_push_copy
.L_matrix_translate_by_06043F5C:
    .4byte matrix_translate_by
.L_in_view_06043F60:
    .4byte in_view
.L_matrix_rotate_z_06043F64:
    .4byte matrix_rotate_z
.L_pool_06043F68:
    .4byte CAR_MODEL_8
.L_draw_model_06043F6C:
    .4byte draw_model
.L_pool_06043F70:  /* draw_pit_man_part: where each part's model is */
    .4byte CAR_MODEL_A
    .4byte CAR_MODEL_B
    .4byte CAR_MODEL_C
    .4byte CAR_MODEL_D
    .4byte CAR_MODEL_E
    .4byte CAR_MODEL_F
    .4byte CAR_MODEL_10
    .4byte CAR_MODEL_12
    .4byte CAR_MODEL_13
    .4byte CAR_MODEL_15
    .4byte CAR_MODEL_14
    .4byte CAR_MODEL_18
    .4byte CAR_MODEL_16
    .4byte CAR_MODEL_17
    .4byte CAR_MODEL_19
    .4byte CAR_MODEL_1C
    .4byte CAR_MODEL_1A
    .4byte CAR_MODEL_1B
    .4byte CAR_MODEL_1D
    .4byte CAR_MODEL_1E
    .4byte CAR_MODEL_1F
.L_wpool_06043FC4:
    .2byte 0x0000
.L_wpool_06043FC6:
    .2byte 0x0000
.L_wpool_06043FC8:
    .2byte 0x0000
.L_wpool_06043FCA:
    .2byte 0x0000
.L_wpool_06043FCC:
    .2byte 0x0000
.L_wpool_06043FCE:
    .2byte 0x0000
    .balign 4
.L_pool_06043FD0:
    .byte 0xFF, 0xFF /* UNKNOWN 0xFFFF */
.L_wpool_06043FD2:
    .2byte 0xFD71
.L_wpool_06043FD4:
    .2byte 0x0000
.L_wpool_06043FD6:
    .2byte 0x0000
.L_wpool_06043FD8:
    .2byte 0x0000
.L_wpool_06043FDA:
    .2byte 0x0000
    .balign 4
.L_pool_06043FDC:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06043FDE:
    .2byte 0x4A3D
.L_wpool_06043FE0:
    .2byte 0x0000
.L_wpool_06043FE2:
    .2byte 0x0000
.L_wpool_06043FE4:
    .2byte 0xFFFF
.L_wpool_06043FE6:
    .2byte 0xC290
    .balign 4
.L_pool_06043FE8:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06043FEA:
    .2byte 0x4312
.L_wpool_06043FEC:
    .2byte 0x0000
.L_wpool_06043FEE:
    .2byte 0x0000
.L_wpool_06043FF0:
    .2byte 0x0000
.L_wpool_06043FF2:
    .2byte 0x0000
    .balign 4
.L_pool_06043FF4:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06043FF6:
    .2byte 0x3645
.L_wpool_06043FF8:
    .2byte 0x0000
.L_wpool_06043FFA:
    .2byte 0x0000
.L_wpool_06043FFC:
    .2byte 0x0000
.L_wpool_06043FFE:
    .2byte 0x0000
    .balign 4
.L_pool_06044000:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06044002:
    .2byte 0x4A3D
.L_wpool_06044004:
    .2byte 0x0000
.L_wpool_06044006:
    .2byte 0x0000
.L_wpool_06044008:
    .2byte 0x0000
.L_wpool_0604400A:
    .2byte 0x3D70
    .balign 4
.L_pool_0604400C:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_0604400E:
    .2byte 0x4312
.L_wpool_06044010:
    .2byte 0x0000
.L_wpool_06044012:
    .2byte 0x0000
.L_wpool_06044014:
    .2byte 0x0000
.L_wpool_06044016:
    .2byte 0x0000
    .balign 4
.L_pool_06044018:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_0604401A:
    .2byte 0x3645
.L_wpool_0604401C:
    .2byte 0x0000
.L_wpool_0604401E:
    .2byte 0x0000
.L_wpool_06044020:
    .2byte 0x0000
.L_wpool_06044022:
    .2byte 0x0000
    .balign 4
.L_pool_06044024:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06044026:
    .2byte 0x0000
.L_wpool_06044028:
    .2byte 0x0000
.L_wpool_0604402A:
    .2byte 0x0000
.L_wpool_0604402C:
    .2byte 0x0000
.L_wpool_0604402E:
    .2byte 0x0000
    .balign 4
.L_pool_06044030:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06044032:
    .2byte 0x2E14
.L_wpool_06044034:
    .2byte 0x0000
.L_wpool_06044036:
    .2byte 0x0000
.L_wpool_06044038:
    .2byte 0xFFFF
.L_wpool_0604403A:
    .2byte 0xE8F6
    .balign 4
.L_pool_0604403C:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_0604403E:
    .2byte 0x63D7
.L_wpool_06044040:
    .2byte 0x0000
.L_wpool_06044042:
    .2byte 0x0000
.L_wpool_06044044:
    .2byte 0x0000
.L_wpool_06044046:
    .2byte 0x0000
    .balign 4
.L_pool_06044048:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_0604404A:
    .2byte 0x2E14
.L_wpool_0604404C:
    .2byte 0x0000
.L_wpool_0604404E:
    .2byte 0x0000
.L_wpool_06044050:
    .2byte 0x0000
.L_wpool_06044052:
    .2byte 0x170A
    .balign 4
.L_pool_06044054:
    .byte 0x00, 0x00 /* UNKNOWN 0x0000 */
.L_wpool_06044056:
    .2byte 0x63D7
.L_wpool_06044058:
    .2byte 0x0000
.L_wpool_0604405A:
    .2byte 0x0000
.L_wpool_0604405C:
    .2byte 0x0000
.L_wpool_0604405E:
    .2byte 0x0000
