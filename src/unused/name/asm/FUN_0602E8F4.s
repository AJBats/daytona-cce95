/* FUN_0602E8F4: CCE's 0602E8F4-0602E90B
 * Nothing in the program leads here. */
    .global FUN_0602E8F4
FUN_0602E8F4:
    mov.l .L_backup_init_0602E908, r1
    mov.l .L_pool_0602E904, r2
    mov #0x0, r0
.L_0602E8FA:
    dt r2
    bf/s .L_0602E8FA
    mov.b r0, @-r1
    rts
    nop
    .balign 4
.L_pool_0602E904:
    .4byte 0x000044B4
.L_backup_init_0602E908:
    .4byte backup_init
