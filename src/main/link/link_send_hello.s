/* link_send_hello: CCE's 0600812C-0600813D
 * On the slave CPU: sends the hello of 16 bytes (TONBE11-19-1996). */
    .global link_send_hello
link_send_hello:
    sts.l pr, @-r15
    mov.l .L_serial_send_byte_060081EC, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_link_hello_text_060081F0, r4
    mov #0x10, r5
    mov.l .L_serial_send_dma_060081F4, r2
    jmp @r2
    lds.l @r15+, pr
