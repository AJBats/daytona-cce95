/* link_reset_input: CCE's 06007EA4-06007EBF
 * Clears the value to send and works out which of the two consoles this is (link_player). */
    .global link_reset_input
link_reset_input:
    mov.l .L_link_send_value_06007F54, r3
    mov #0x0, r4
    mov.l .L_link_player_06007F58, r5
    mov.w r4, @r3
    mov.l .L_pool_06007F5C, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_06007EBA
    mov #0x1, r1
    bra .L_06007EBC
    mov.b r1, @r5
.L_06007EBA:
    mov.b r4, @r5
.L_06007EBC:
    rts
    nop
