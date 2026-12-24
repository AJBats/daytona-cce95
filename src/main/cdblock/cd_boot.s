/* cd_boot: CCE's 0600978A-060097AF
 * Resets the CD block and, if the BIOS accepts the disc, starts it. That 0600029C checks the disc
 * and 06000288 starts it is from public notes on the BIOS. */
    .global cd_boot
cd_boot:
    sts.l pr, @-r15
    bsr change_clock_320
    nop
    bsr cd_reset_for_boot
    nop
    tst r0, r0
    bf .L_060097AA
    mov.l .L_pool_06009828, r1
    mov.l @r1, r0
    jsr @r0
    mov #0x0, r4
    mov r0, r4
    tst r4, r4
    bf .L_060097AA
    bra cd_boot_disc
    lds.l @r15+, pr
.L_060097AA:
    lds.l @r15+, pr
    rts
    nop
