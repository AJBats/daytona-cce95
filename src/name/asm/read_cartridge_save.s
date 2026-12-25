/* read_cartridge_save: CCE's 0602A2E4-0602A305
 * The same code as the backup program's read_cartridge_save.
 * Nothing in the program leads here. */
    .global read_cartridge_save
read_cartridge_save:
    sts.l pr, @-r15
    mov.l .L_DAT_0603C880_0602A400, r6
    mov.l .L_save_names_0602A404, r5
    mov.l .L_DAT_0603F8F0_0602A408, r4
    mov.l .L_backup_read_0602A40C, r3
    mov.w @r4, r4
    jsr @r3
    extu.w r4, r4
    mov.l .L_DAT_0603C85F_0602A410, r5
    mov r0, r4
    mov.b @r5, r3
    tst r4, r4
    add #0x1, r3
    mov.b r3, @r5
    lds.l @r15+, pr
    rts
    mov r4, r0
