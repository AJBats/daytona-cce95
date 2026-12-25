/* backup_empty_routine: CCE's 0603EC54-0603EC7F
 * Does nothing; stands in at 06000340 and 06000344. */
    .global backup_empty_routine
backup_empty_routine:
    rts
    nop
.L_wpool_0603EC58:
    .2byte 0xFF0F
    .2byte 0xFFFF
    .balign 4
.L_pool_0603EC5C:
    .4byte program_ram + 0x8
.L_pool_0603EC60:
    .4byte BUP_LIBRARY
.L_pool_0603EC64:
    .4byte SMPC_SF
.L_pool_0603EC68:
    .4byte SMPC_COMREG
.L_pool_0603EC6C:
    .4byte SYS_SETSCUIM
.L_pool_0603EC70:
    .4byte program_ram
.L_backup_empty_routine_0603EC74:
    .4byte backup_empty_routine
.L_pool_0603EC78:
    .4byte program_ram + 0x4
.L_pool_0603EC7C:
    .4byte SYS_CHGSCUIM
