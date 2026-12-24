/* serial_send_byte: CCE's 06008978-060089A5
 * Sends the byte r4 by the serial port. */
    .global serial_send_byte
serial_send_byte:
    mov.w .L_wpool_06008A30, r5
.L_0600897A:
    mov.w .L_wpool_06008A3C, r0
    mov.l @(r0, r5), r0
    tst r0, r0
    bf .L_0600897A
    mov.w .L_wpool_06008A34, r5
    mov.w .L_wpool_06008A3E, r6
    mov.b @(2, r5), r0
    extu.b r0, r7
    mov.b @(2, r5), r0
    and #0x7F, r0
    mov.b r0, @(2, r5)
.L_06008990:
    mov.b @(4, r5), r0
    extu.b r0, r0
    tst r6, r0
    bt .L_06008990
    mov r4, r0
    mov.b r0, @(3, r5)
    mov #0x7F, r0
    mov.b r0, @(4, r5)
    mov r7, r0
    rts
    mov.b r0, @(2, r5)
