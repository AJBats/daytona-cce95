/* cd_flag_set: CCE's 060097F8-06009837
 * r0 = 1 if any of the bits r4 is set in the CD block's HIRQ. */
    .global cd_flag_set
cd_flag_set:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cd_get_flags_06009834, r3
    mov.l r4, @r15
    jsr @r3
    nop
    mov.l @r15, r2
    add #0x4, r15
    lds.l @r15+, pr
    and r2, r0
    tst r0, r0
    movt r0
    rts
    xor #0x1, r0
.L_wpool_06009814:
    .2byte 0xFF0F
    .2byte 0xFFFF
    .balign 4
.L_pool_06009818:
    .4byte SYS_SETSCUIM
.L_pool_0600981C:
    .4byte 0x0000BFFF
.L_pool_06009820:
    .4byte KERNEL_DISC_IS
.L_pool_06009824:
    .4byte SYS_EXECDMP
.L_pool_06009828:
    .4byte KERNEL_CHECK_DISC
.L_pool_0600982C:
    .4byte SYS_CHGSYSCK
.L_cd_init_06009830:
    .4byte cd_init
.L_cd_get_flags_06009834:
    .4byte cd_get_flags
