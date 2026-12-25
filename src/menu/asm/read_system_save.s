/* read_system_save: CCE's 06035876-06035897
 * The same code as the backup program's read_system_save.
 * Nothing in the program leads here. */
    .global read_system_save
read_system_save:
    sts.l pr, @-r15
    mov.l .L_DAT_060539D4_06035970, r6
    mov.l .L_save_names_06035974, r5
    mov.l .L_DAT_06056A20_06035984, r4
    mov.w @r4, r4
    mov.l .L_backup_read_0603597C, r3
    jsr @r3
    extu.w r4, r4
    mov r0, r4
    mov.l .L_DAT_060539B3_06035980, r5
    tst r4, r4
    mov.b @r5, r3
    add #0x1, r3
    mov.b r3, @r5
    lds.l @r15+, pr
    rts
    mov r4, r0
