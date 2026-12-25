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
.L_backup_locks_06057A68:
    .4byte backup_locks
.L_pool_06057A6C:
    .4byte BUP_LIBRARY
.L_pool_06057A70:
    .4byte SMPC_SF
.L_pool_06057A74:
    .4byte SMPC_COMREG
.L_pool_06057A78:
    .4byte SYS_SETSCUIM
.L_backup_vector_1_06057A7C:
    .4byte backup_vector_1
.L_backup_empty_routine_06057A80:
    .4byte backup_empty_routine
.L_backup_vector_2_06057A84:
    .4byte backup_vector_2
.L_pool_06057A88:
    .4byte SYS_CHGSCUIM
