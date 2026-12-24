/* draw_ring_letter: CCE's 06029848-060299A3
 * Draws one letter of the ring, r4 its model and r5 its angle: brighter the nearer the front, none
 * at the back. The one in front goes to front_letter. */
    .global draw_ring_letter
draw_ring_letter:
    mov.l r14, @-r15
    exts.w r5, r3
    mov.w .L_wpool_0602991A, r2
    mov.l r13, @-r15
    mov.l r12, @-r15
    cmp/hi r2, r3
    mov.l r11, @-r15
    mov r4, r11
    mov.l r10, @-r15
    mov #0x0, r4
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_ring_letter_0602992C, r9
    bt/s .L_0602987C
    mov r4, r12
    exts.w r5, r3
    cmp/ge r4, r3
    bt .L_06029870
    bra .L_0602998E
    nop
.L_06029870:
    mov.w .L_wpool_0602991C, r2
    exts.w r5, r3
    cmp/ge r2, r3
    bf .L_0602987C
    bra .L_0602998E
    nop
.L_0602987C:
    mov.l .L_ring_stops_06029930, r4
    exts.w r5, r14
    mov.w .L_wpool_0602991E, r3
    mov.w @r4, r4
    add r4, r3
    cmp/ge r3, r14
    bt .L_0602989A
    mov.w .L_wpool_06029920, r3
    add r4, r3
    cmp/gt r3, r14
    bf .L_0602989A
    mov #0x1, r12
    mov.b @r9, r3
    mov.l .L_front_letter_06029934, r2
    mov.b r3, @r2
.L_0602989A:
    mov.l .L_matrix_reset_call_06029938, r3
    jsr @r3
    nop
    mov.l .L_pool_0602993C, r5
    mov r0, r13
    mov.l .L_matrix_translate_y_r5_06029940, r2
    jsr @r2
    mov r0, r4
    mov.l .L_pool_06029944, r5
    mov.l .L_matrix_translate_z_r5_06029948, r3
    jsr @r3
    mov r13, r4
    mov r14, r5
    mov.l .L_FUN_06033178_0602994C, r2
    jsr @r2
    mov r13, r4
    mov.l .L_pool_06029950, r5
    mov.l .L_matrix_translate_z_r5_06029948, r3
    jsr @r3
    mov r13, r4
    tst r12, r12
    mov.l .L_draw_model_4_call_06029954, r10
    bt .L_060298EA
    mov.l .L_front_letter_06029934, r3
    mov.b @r3, r0
    cmp/eq #0x1B, r0
    bt/s .L_060298D8
    mov r0, r4
    mov r4, r0
    cmp/eq #0x1C, r0
    bf .L_060298DE
.L_060298D8:
    mov.l .L_pool_06029958, r6
    bra .L_060298E0
    nop
.L_060298DE:
    mov.l .L_pool_0602995C, r6
.L_060298E0:
    mov r11, r5
    jsr @r10
    mov r13, r4
    bra .L_0602998E
    nop
.L_060298EA:
    mov.w .L_wpool_06029922, r3
    cmp/gt r3, r14
    bf .L_060298F6
    mov.l .L_pool_06029960, r6
    bra .L_06029988
    nop
.L_060298F6:
    mov.w .L_wpool_06029924, r2
    cmp/gt r2, r14
    bf .L_06029902
    mov.l .L_pool_06029964, r6
    bra .L_06029988
    nop
.L_06029902:
    mov.w .L_wpool_06029926, r1
    cmp/gt r1, r14
    bf .L_0602990E
    mov.l .L_pool_06029968, r6
    bra .L_06029988
    nop
.L_0602990E:
    mov.w .L_wpool_06029928, r3
    cmp/gt r3, r14
    bf .L_06029970
    mov.l .L_pool_0602996C, r6
    bra .L_06029988
    nop
.L_wpool_0602991A:
    .2byte 0xD000
.L_wpool_0602991C:
    .2byte 0x3000
.L_wpool_0602991E:
    .2byte 0x0469
.L_wpool_06029920:
    .2byte 0xFB97
.L_wpool_06029922:
    .2byte 0x2800
.L_wpool_06029924:
    .2byte 0x2000
.L_wpool_06029926:
    .2byte 0x1800
.L_wpool_06029928:
    .2byte 0x1000
    .2byte 0xFFFF
    .balign 4
.L_ring_letter_0602992C:
    .4byte ring_letter
.L_ring_stops_06029930:
    .4byte ring_stops
.L_front_letter_06029934:
    .4byte front_letter
.L_matrix_reset_call_06029938:
    .4byte matrix_reset_call
.L_pool_0602993C:
    .4byte 0x00015000
.L_matrix_translate_y_r5_06029940:
    .4byte matrix_translate_y_r5
.L_pool_06029944:
    .4byte 0x00100000
.L_matrix_translate_z_r5_06029948:
    .4byte matrix_translate_z_r5
.L_FUN_06033178_0602994C:
    .4byte FUN_06033178
.L_pool_06029950:
    .4byte 0xFFF7A000
.L_draw_model_4_call_06029954:
    .4byte draw_model_4_call
.L_pool_06029958:
    .4byte 0x0000814F
.L_pool_0602995C:
    .4byte 0x000095E0
.L_pool_06029960:
    .4byte 0x00008421
.L_pool_06029964:
    .4byte 0x00008842
.L_pool_06029968:
    .4byte 0x00008C63
.L_pool_0602996C:
    .4byte 0x00009084
.L_06029970:
    mov.w .L_wpool_06029A7A, r2
    cmp/gt r2, r14
    bf .L_0602997C
    mov.l .L_pool_06029A80, r6
    bra .L_06029988
    nop
.L_0602997C:
    cmp/pl r14
    bf .L_06029986
    mov.l .L_pool_06029A84, r6
    bra .L_06029988
    nop
.L_06029986:
    mov.l .L_pool_06029A88, r6
.L_06029988:
    mov r11, r5
    jsr @r10
    mov r13, r4
.L_0602998E:
    mov.b @r9, r3
    add #0x1, r3
    mov.b r3, @r9
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
