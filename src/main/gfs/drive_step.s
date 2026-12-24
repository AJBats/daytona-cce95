/* drive_step: CCE's 0600DE4A-0600DFAF
 * The CD's step for a file: starts the reading, sees how far it is, ends it. */
    .global drive_step
drive_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    mov r4, r13
    mov.l r11, @-r15
    sts.l pr, @-r15
    add #-0x24, r15
    mov r15, r5
    add #0xC, r5
    mov r15, r4
    add #0x4, r4
    bsr drive_get_state
    add #0x1C, r14
    mov r0, r12
    mov.l .L_drive_state_now_0600DF14, r2
    mov r15, r6
    mov.l .L_drive_sector_now_0600DF18, r1
    mov r12, r5
    mov.l r0, @r2
    mov.l @(4, r15), r3
    mov.l r3, @r1
    bsr drive_check_state
    mov r13, r4
    tst r0, r0
    bf .L_0600DE84
    mov.l @r15, r0
    bra .L_0600DFA2
    nop
.L_0600DE84:
    mov.l .L_gfs_memory_0600DF1C, r11
    mov.l .L_drive_is_mine_0600DF20, r3
    jsr @r3
    mov r14, r4
    tst r0, r0
    bf .L_0600DF54
    mov r15, r6
    mov r15, r5
    add #0x8, r5
    bsr drive_plan_read
    mov r13, r4
    tst r0, r0
    bf .L_0600DEA4
    mov.l @r15, r0
    bra .L_0600DFA2
    nop
.L_0600DEA4:
    mov.l .L_drive_take_0600DF24, r3
    jsr @r3
    mov r14, r4
    tst r0, r0
    bf .L_0600DEB2
    bra .L_0600DFA2
    mov #0x8, r0
.L_0600DEB2:
    mov.l .L_drive_connect_0600DF28, r3
    jsr @r3
    mov r14, r4
    tst r0, r0
    bf .L_0600DEC0
    bra .L_0600DFA2
    mov #0x8, r0
.L_0600DEC0:
    mov #0x1, r4
    mov r15, r3
    add #0x10, r3
    mov r15, r2
    mov.l r4, @r3
    mov #0x10, r0
    mov.l @(40, r14), r3
    add #0x10, r2
    mov.l r3, @(4, r2)
    mov r15, r2
    add #0x10, r2
    mov r15, r3
    mov.l r4, @(8, r2)
    add #0x10, r3
    mov.l @(44, r14), r1
    mov r15, r4
    mov r15, r2
    add #0x10, r2
    mov.l @(4, r2), r2
    add #0x10, r4
    sub r2, r1
    mov #0x0, r2
    mov.l r1, @(12, r3)
    mov r15, r3
    add #0x10, r3
    mov.b r2, @(r0, r3)
    mov.l .L_cdr_play_0600DF2C, r3
    jsr @r3
    mov.l @(28, r14), r5
    tst r0, r0
    mov.l r0, @r15
    bt .L_0600DF30
    bra .L_0600DFA2
    mov #0x8, r0
    .balign 4
.L_modulo_hardware_0600DF04:
    .4byte modulo_hardware
.L_drive_take_buffer_0600DF08:
    .4byte drive_take_buffer
.L_pool_0600DF0C:
    .4byte 0x7FFFFFFF
.L_drive_sectors_in_0600DF10:
    .4byte drive_sectors_in
.L_drive_state_now_0600DF14:
    .4byte drive_state_now
.L_drive_sector_now_0600DF18:
    .4byte drive_sector_now
.L_gfs_memory_0600DF1C:
    .4byte gfs_memory
.L_drive_is_mine_0600DF20:
    .4byte drive_is_mine
.L_drive_take_0600DF24:
    .4byte drive_take
.L_drive_connect_0600DF28:
    .4byte drive_connect
.L_cdr_play_0600DF2C:
    .4byte cdr_play
.L_0600DF30:
    mov.l @(8, r15), r3
    mov #0x58, r0
    mov.w .L_wpool_0600E02A, r1
    mov.l @(r0, r13), r2
    add r3, r2
    mov r15, r3
    mov.l r2, @(r0, r13)
    add #0x10, r3
    mov.l @r11, r0
    mov.l @(4, r3), r2
    add r0, r1
    mov.l r2, @r1
    mov.l @r11, r3
    mov.l @(44, r14), r2
    mov.w .L_wpool_0600E02C, r0
    mov.l r2, @(r0, r3)
    bra .L_0600DFA2
    mov #0x1, r0
.L_0600DF54:
    mov.l @(44, r14), r3
    mov.l @(4, r15), r2
    cmp/ge r3, r2
    bf .L_0600DFA0
    mov.l @(12, r15), r0
    tst #0x4, r0
    bf .L_0600DF66
    tst r12, r12
    bf .L_0600DFA0
.L_0600DF66:
    mov.l .L_drive_give_up_0600E030, r2
    jsr @r2
    mov r14, r4
    mov #0x58, r0
    mov.l @(r0, r13), r3
    mov #0x54, r0
    mov.l @(r0, r13), r2
    cmp/eq r3, r2
    bf .L_0600DF9C
    mov.l .L_gfs_memory_0600E034, r1
    mov.l @r1, r3
    mov.l @(4, r15), r2
    mov.w .L_wpool_0600E02C, r0
    mov.l @(r0, r3), r3
    cmp/gt r2, r3
    bt .L_0600DF9C
    mov r12, r0
    cmp/eq #0x2, r0
    bt .L_0600DF9C
    mov.l @r11, r3
    mov r3, r2
    mov.w .L_wpool_0600E02C, r0
    mov.l @(r0, r2), r1
    add #-0x4, r0
    mov.l r1, @(r0, r3)
    bra .L_0600DFA2
    mov #0x4, r0
.L_0600DF9C:
    bra .L_0600DFA2
    mov #0x2, r0
.L_0600DFA0:
    mov #0x2, r0
.L_0600DFA2:
    add #0x24, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
