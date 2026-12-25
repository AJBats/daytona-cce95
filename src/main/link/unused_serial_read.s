/* unused_serial_read: CCE's 06008882-060088EF
 * Reads a byte from the serial port, or says there is none or an error. */
    .global unused_serial_read
unused_serial_read:
    add #-0x4, r15
    mov.w .L_wpool_060088C2, r4
    mov.b @(2, r4), r0
    extu.b r0, r6
    mov.b @(2, r4), r0
    and #0xBF, r0
    mov.b r0, @(2, r4)
    mov.b @(4, r4), r0
    extu.b r0, r0
    and #0x78, r0
    tst r0, r0
    mov.l r0, @r15
    bf .L_060088A0
    bra .L_060088B8
    mov #-0x1, r5
.L_060088A0:
    mov.l @r15, r0
    not r0, r0
    mov.b r0, @(4, r4)
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_060088B2
    mov.b @(5, r4), r0
    bra .L_060088B8
    extu.b r0, r5
.L_060088B2:
    mov.l .L_pool_060088EC, r3
    mov.l @r15, r5
    or r3, r5
.L_060088B8:
    mov r6, r0
    mov.b r0, @(2, r4)
    mov r5, r0
    rts
    add #0x4, r15
.L_wpool_060088C2:
    .2byte 0xFE00
.L_wpool_060088C4:
    .2byte 0xFE70
.L_wpool_060088C6:
    .2byte 0x0140
.L_wpool_060088C8:
    .2byte 0x011C
.L_wpool_060088CA:
    .2byte 0x012C
.L_wpool_060088CC:
    .2byte 0xFE10
.L_wpool_060088CE:
    .2byte 0xFE60
.L_wpool_060088D0:
    .2byte 0x0FFF
.L_wpool_060088D2:
    .2byte 0x0082
.L_wpool_060088D4:
    .2byte 0x0087
    .2byte 0xFFFF
    .balign 4
.L_serial_clock_dividers_060088D8:
    .4byte serial_clock_dividers
.L_serial_clock_bits_060088DC:
    .4byte serial_clock_bits
.L_pool_060088E0:
    .4byte 0x00100000
.L_divide_long_060088E4:
    .4byte divide_long
.L_pool_060088E8:
    .4byte 0x0000F0FF
.L_pool_060088EC:
    .4byte 0x80000000
