/* drive_give_up: CCE's 0600E9BE-0600E9E7
 * Gives the drive up. */
    .global drive_give_up
drive_give_up:
    add #-0x4, r15
    mov.l .L_cdr_free_drive_0600E9E4, r3
    mov.l r4, @r15
    mov.l @(28, r4), r4
    jmp @r3
    add #0x4, r15
    .2byte 0xFFFF
    .balign 4
.L_cdr_end_data_0600E9CC:
    .4byte cdr_end_data
.L_cdr_seek_0600E9D0:
    .4byte cdr_seek
.L_cdr_ask_connect_0600E9D4:
    .4byte cdr_ask_connect
.L_cdr_wait_0600E9D8:
    .4byte cdr_wait
.L_cdr_take_drive_0600E9DC:
    .4byte cdr_take_drive
.L_cdr_has_drive_0600E9E0:
    .4byte cdr_has_drive
.L_cdr_free_drive_0600E9E4:
    .4byte cdr_free_drive
