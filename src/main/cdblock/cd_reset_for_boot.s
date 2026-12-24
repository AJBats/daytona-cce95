/* cd_reset_for_boot: CCE's 060097B8-060097F7
 * Resets the CD block, waits for the disc to be read, and goes to its first folder. */
    .global cd_reset_for_boot
cd_reset_for_boot:
    sts.l pr, @-r15
    mov #0x0, r7
    mov.l .L_cd_init_06009830, r3
    mov r7, r6
    mov r7, r5
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bt .L_060097D0
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060097D0:
    bsr cd_wait_flag
    mov #0x40, r4
    tst r0, r0
    bt .L_060097DE
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060097DE:
    bsr cd_check_disc
    nop
    tst r0, r0
    bt .L_060097EC
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060097EC:
    bsr cd_leave_folders
    nop
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
