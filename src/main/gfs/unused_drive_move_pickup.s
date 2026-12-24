/* unused_drive_move_pickup: CCE's 0600E0AC-0600E135
 * Sends the drive to the file's place. */
    .global unused_drive_move_pickup
unused_drive_move_pickup:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    mov r14, r13
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r5, @r15
    mov #0x0, r5
    bsr drive_get_state
    mov r5, r4
    tst r0, r0
    bt .L_0600E0CA
    bra .L_0600E12A
    mov #-0x14, r0
.L_0600E0CA:
    mov r14, r4
    mov.l .L_drive_take_0600E158, r3
    jsr @r3
    add #0x1C, r4
    tst r0, r0
    bf .L_0600E0DA
    bra .L_0600E12A
    mov #-0x14, r0
.L_0600E0DA:
    mov r15, r3
    add #0x4, r3
    mov #0x1, r2
    mov.l r2, @r3
    mov r15, r3
    mov.l @r15, r5
    add #0x4, r3
    mov r3, r8
    add #0x4, r8
    bsr drive_interleave
    mov r13, r4
    mov.l @(4, r13), r2
    mov r15, r5
    mov.l .L_drive_stop_if_mine_0600E15C, r3
    mov r14, r4
    add r2, r0
    add #0x4, r5
    mov.l r0, @r8
    jsr @r3
    add #0x1C, r4
    cmp/eq #-0xD, r0
    bt .L_0600E11A
    cmp/eq #-0x9, r0
    bt .L_0600E116
    cmp/eq #0x0, r0
    bt .L_0600E112
    bra .L_0600E11E
    nop
.L_0600E112:
    bra .L_0600E120
    mov #0x0, r13
.L_0600E116:
    bra .L_0600E120
    mov #-0x14, r13
.L_0600E11A:
    bra .L_0600E120
    mov #-0x17, r13
.L_0600E11E:
    mov #-0x1, r13
.L_0600E120:
    mov.l .L_drive_give_up_0600E160, r2
    mov r14, r4
    jsr @r2
    add #0x1C, r4
    mov r13, r0
.L_0600E12A:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
