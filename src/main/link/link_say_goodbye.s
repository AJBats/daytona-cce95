/* link_say_goodbye: CCE's 06007EC0-06007ECF
 * Sends FFFF, which ends the link, and waits a frame. */
    .global link_say_goodbye
link_say_goodbye:
    sts.l pr, @-r15
    mov.l .L_pool_06007F60, r3
    mov.l .L_link_send_value_06007F54, r2
    bsr link_step
    mov.w r3, @r2
    mov.l .L_wait_frame_06007F64, r3
    jmp @r3
    lds.l @r15+, pr
