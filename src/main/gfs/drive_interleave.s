/* drive_interleave: CCE's 0600E136-0600E18D
 * Turns a sector's number in the file into its distance on the disc, for a file stored in pieces
 * with gaps. */
    .global drive_interleave
drive_interleave:
    sts.l pr, @-r15
    mov.b @(12, r4), r0
    tst r0, r0
    bf .L_0600E164
    lds.l @r15+, pr
    rts
    mov r5, r0
.L_wpool_0600E144:
    .2byte 0x00FF
    .2byte 0xFFFF
    .balign 4
.L_drive_is_mine_0600E148:
    .4byte drive_is_mine
.L_cdr_play_0600E14C:
    .4byte cdr_play
.L_drive_get_place_0600E150:
    .4byte drive_get_place
.L_drive_set_place_0600E154:
    .4byte drive_set_place
.L_drive_take_0600E158:
    .4byte drive_take
.L_drive_stop_if_mine_0600E15C:
    .4byte drive_stop_if_mine
.L_drive_give_up_0600E160:
    .4byte drive_give_up
.L_0600E164:
    mov.b @(12, r4), r0
    mov r5, r1
    mov.l .L_divide_hardware_0600E25C, r3
    extu.b r0, r6
    jsr @r3
    mov r6, r0
    mov.l .L_modulo_hardware_0600E260, r2
    mov r0, r3
    mov.b @(13, r4), r0
    mov r5, r1
    extu.b r0, r0
    add r6, r0
    mul.l r0, r3
    sts macl, r0
    mov r0, r3
    jsr @r2
    mov r6, r0
    add r3, r0
    lds.l @r15+, pr
    rts
    nop
