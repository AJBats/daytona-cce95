/* link_init: CCE's 060080FA-0600812B
 * Clears the link's records and lets the slave CPU open the port. */
    .global link_init
link_init:
    mov #0x0, r2
    sts.l pr, @-r15
    mov #0x1, r0
    mov.l .L_pool_060081D0, r4
    mov.l .L_link_state_060081D4, r3
    add r4, r3
    mov.b r2, @r3
    mov.l .L_link_state_060081D4, r3
    add r3, r4
    mov.b r0, @(1, r4)
    mov.l .L_link_start_serial_060081D8, r4
    mov.l .L_run_on_slave_060081DC, r2
    jsr @r2
    nop
    mov.w .L_wpool_060081B2, r6
    mov.l .L_link_sent_packets_060081E0, r4
    mov.l .L_fill_bytes_060081E4, r3
    jsr @r3
    mov #0x0, r5
    mov.l .L_link_records_060081E8, r4
    mov #0x28, r6
    mov.l .L_fill_bytes_060081E4, r2
    mov #0x0, r5
    jmp @r2
    lds.l @r15+, pr
