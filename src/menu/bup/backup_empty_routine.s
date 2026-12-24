/* backup_empty_routine: CCE's 06057A60-06057A8B
 * Does nothing; stands in at 06000340 and 06000344. */
    .global backup_empty_routine
backup_empty_routine:
    rts
    nop
.L_wpool_06057A64:
    .2byte 0xFF0F
    .2byte 0xFFFF
    .balign 4
.L_DAT_06057954_06057A68:
    .4byte DAT_06057954
.L_pool_06057A6C:
    .4byte 0x06000358
.L_pool_06057A70:
    .4byte 0x20100063
.L_pool_06057A74:
    .4byte 0x2010001F
.L_pool_06057A78:
    .4byte 0x06000340
.L_DAT_0605794C_06057A7C:
    .4byte DAT_0605794C
.L_backup_empty_routine_06057A80:
    .4byte backup_empty_routine
.L_DAT_06057950_06057A84:
    .4byte DAT_06057950
.L_pool_06057A88:
    .4byte 0x06000344
