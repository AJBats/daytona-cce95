/* unused_serial_send_stop: CCE's 06008A18-06008A5B
 * Stops that DMA. */
    .global unused_serial_send_stop
unused_serial_send_stop:
    mov.w .L_wpool_06008A30, r4
    mov #0x0, r5
    mov.w .L_wpool_06008A40, r0
    add #-0x4, r15
    mov.l @(r0, r4), r3
    mov.l r3, @r15
    mov.w .L_wpool_06008A40, r0
    mov.l r5, @(r0, r4)
    mov r5, r0
    mov.b r0, @(1, r4)
    rts
    add #0x4, r15
.L_wpool_06008A30:
    .2byte 0xFE70
.L_wpool_06008A32:
    .2byte 0x012C
.L_wpool_06008A34:
    .2byte 0xFE00
.L_wpool_06008A36:
    .2byte 0x0120
.L_wpool_06008A38:
    .2byte 0x0140
.L_wpool_06008A3A:
    .2byte 0x4041
.L_wpool_06008A3C:
    .2byte 0x0118
.L_wpool_06008A3E:
    .2byte 0x0080
.L_wpool_06008A40:
    .2byte 0x011C
.L_wpool_06008A42:
    .2byte 0x0110
.L_wpool_06008A44:
    .2byte 0x1041
    .2byte 0xFFFF
    .balign 4
.L_DAT_060135E8_06008A48:
    .4byte DAT_060135E8
.L_pool_06008A4C:
    .4byte 0x00FFFFFF
.L_DAT_060135F0_06008A50:
    .4byte DAT_060135F0
.L_DAT_060135E4_06008A54:
    .4byte DAT_060135E4
.L_DAT_060135EC_06008A58:
    .4byte DAT_060135EC
