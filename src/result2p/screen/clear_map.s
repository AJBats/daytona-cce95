/* clear_map: CCE's 0602935E-060293A7
 * Clears cell 1DE0h and fills the map at 25E20000 with it. */
    .global clear_map
clear_map:
    mov #0x20, r5
    mov.l .L_pool_060293A0, r6
    bra .L_0602936A
    mov #0x0, r4
.L_06029366:
    mov.b r4, @r6
    add #0x1, r6
.L_0602936A:
    tst r5, r5
    bf/s .L_06029366
    add #-0x1, r5
    mov.w .L_wpool_06029390, r6
    mov.l .L_pool_060293A4, r5
    mov.w .L_wpool_06029392, r4
    bra .L_0602937E
    nop
.L_0602937A:
    mov.w r4, @r5
    add #0x2, r5
.L_0602937E:
    tst r6, r6
    bf/s .L_0602937A
    add #-0x1, r6
    rts
    nop
.L_wpool_06029388:
    .2byte 0x0403
.L_wpool_0602938A:
    .2byte 0x0205
.L_wpool_0602938C:
    .2byte 0x2000
.L_wpool_0602938E:
    .2byte 0x0264
.L_wpool_06029390:
    .2byte 0x4000
.L_wpool_06029392:
    .2byte 0x00EF
    .balign 4
.L_pool_06029394:
    .4byte 0x25F800F8
.L_pool_06029398:
    .4byte 0x25F800FA
.L_pool_0602939C:
    .4byte 0x25E44000
.L_pool_060293A0:
    .4byte 0x25E01DE0
.L_pool_060293A4:
    .4byte 0x25E20000
