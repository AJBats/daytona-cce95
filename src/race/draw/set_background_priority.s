/* set_background_priority: CCE's 0602CD62-0602CD97
 * Sets VDP2's priority of two screens to 7 and 0. */
    .global set_background_priority
set_background_priority:
    mov #0x7, r2
    mov.l .L_pool_0602CD94, r0
    rts
    mov.w r2, @r0
.L_wpool_0602CD6A:
    .2byte 0x0C00
    .balign 4
.L_pool_0602CD6C:
    .4byte 0x25E00000
.L_pool_0602CD70:
    .4byte 0x25E20000
.L_pool_0602CD74:
    .4byte 0x25E40000
.L_pool_0602CD78:
    .4byte 0x25E68000
.L_pool_0602CD7C:
    .4byte main_vdp2_registers
.L_pool_0602CD80:
    .4byte 0x25F80000
.L_pool_0602CD84:
    .4byte 0x0000FFFF
.L_COURSE_0602CD88:
    .4byte COURSE
.L_pool_0602CD8C:
    .4byte DAT_0604EFF0
.L_pool_0602CD90:
    .4byte 0x25E7FFFE
.L_pool_0602CD94:
    .4byte 0x25F800F8
