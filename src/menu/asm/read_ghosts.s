/* read_ghosts: CCE's 06036756-060367C3
 * The same code as the backup program's read_ghosts.
 * Nothing in the program leads here. */
    .global read_ghosts
read_ghosts:
    sts.l pr, @-r15
    mov.l .L_pool_060367B4, r3
    mov.l .L_DAT_060539C8_060367B8, r2
    mov.l .L_DAT_0604188C_0603679C, r5
    mov r3, r6
    mov.l r3, @r2
    mov.l .L_backup_read_060367BC, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_DAT_060539B3_060367C0, r5
    mov.b @r5, r2
    lds.l @r15+, pr
    add #0x1, r2
    rts
    mov.b r2, @r5
    .balign 4
.L_pool_06036774:
    .4byte SHARED_SAVE_FLAGS
.L_DAT_060410D0_06036778:
    .4byte DAT_060410D0
.L_DAT_060539D4_0603677C:
    .4byte DAT_060539D4
.L_write_save_file_06036780:
    .4byte write_save_file
.L_DAT_06056A20_06036784:
    .4byte DAT_06056A20
.L_DAT_06056A44_06036788:
    .4byte DAT_06056A44
.L_pool_0603678C:
    .4byte 0x20100063
.L_pool_06036790:
    .4byte 0x2010001F
.L_save_names_06036794:
    .4byte save_names
.L_backup_delete_06036798:
    .4byte backup_delete
.L_DAT_0604188C_0603679C:
    .4byte DAT_0604188C
.L_pool_060367A0:
    .4byte 0x0000F111
.L_backup_status_060367A4:
    .4byte backup_status
.L_DAT_060539CC_060367A8:
    .4byte DAT_060539CC
.L_pool_060367AC:
    .4byte 0x0021FF00
.L_pool_060367B0:
    .4byte SHARED_GHOST_TIMES
.L_pool_060367B4:
    .4byte 0x00210F00
.L_DAT_060539C8_060367B8:
    .4byte DAT_060539C8
.L_backup_read_060367BC:
    .4byte backup_read
.L_DAT_060539B3_060367C0:
    .4byte DAT_060539B3
