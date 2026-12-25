/* unused_link_clear: CCE's 060345B6-060345FF
 * Clears the link's states. Nothing calls it. */
    .global unused_link_clear
unused_link_clear:
    mov #0x0, r4
    mov.l .L_pool_060345E4, r3
    mov.b r4, @r3
    mov.l .L_pool_060345C8, r2
    mov.b r4, @r2
    mov.l .L_pool_060345D0, r1
    mov.l .L_pool_060345D8, r3
    jmp @r3
    mov.w r4, @r1
    .balign 4
.L_pool_060345C8:
    .4byte main_link_on
.L_pool_060345CC:
    .4byte 0x0000FFFF
.L_pool_060345D0:
    .4byte main_link_error
.L_pool_060345D4:
    .4byte SHARED_MODE
.L_pool_060345D8:
    .4byte main_link_clear
.L_pool_060345DC:
    .4byte main_link_records
.L_pool_060345E0:
    .4byte SHARED_LINK_PLAYER
.L_pool_060345E4:
    .4byte main_link_mode_on
.L_pool_060345E8:
    .4byte main_leave_game
.L_pool_060345EC:
    .4byte main_link_send_value
.L_pool_060345F0:
    .4byte main_link_state + 0x20000000
.L_pool_060345F4:
    .4byte main_link_records + 0x10
.L_pool_060345F8:
    .4byte LINK_CHECKED
.L_pool_060345FC:
    .4byte main_xband_records + 0x10
