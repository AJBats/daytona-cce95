/* backup_empty_routine: CCE's 06040948-06040973
 * Does nothing; stands in at 06000340 and 06000344. */
    .global backup_empty_routine
backup_empty_routine:
    rts
    nop
.L_wpool_0604094C:
    .2byte 0xFF0F
    .2byte 0xFFFF
    .balign 4
.L_backup_locks_06040950:
    .4byte backup_locks
.L_pool_06040954:
    .4byte BUP_LIBRARY
.L_pool_06040958:
    .4byte SMPC_SF
.L_pool_0604095C:
    .4byte SMPC_COMREG
.L_pool_06040960:
    .4byte SYS_SETSCUIM
.L_backup_vector_1_06040964:
    .4byte backup_vector_1
.L_backup_empty_routine_06040968:
    .4byte backup_empty_routine
.L_backup_vector_2_0604096C:
    .4byte backup_vector_2
.L_pool_06040970:
    .4byte SYS_CHGSCUIM
