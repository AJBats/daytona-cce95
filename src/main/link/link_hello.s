/* link_hello: CCE's 0600813E-06008145
 * Lets the slave CPU send the hello. */
    .global link_hello
link_hello:
    mov.l .L_link_send_hello_060081F8, r4
    mov.l .L_run_on_slave_060081DC, r3
    jmp @r3
    nop
