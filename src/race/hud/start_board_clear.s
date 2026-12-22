/* start_board_clear: CCE's 060431BC-060431C5
 * Clears the records that say where the start lights are. */
    .global start_board_clear
start_board_clear:
    mov.l .L_pool_060432B4, r4
    mov #0x70, r6
    mov.l .L_pool_060432B8, r3
    jmp @r3
    mov #0x0, r5
