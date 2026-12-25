/* FUN_0602B142: CCE's 0602B142-0602B167
 * Nothing in the program leads here. */
    .global FUN_0602B142
FUN_0602B142:
    mov #0x1, r4
    mov.l .L_pool_0602B21C, r5
.L_0602B146:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_0602B146
    mov.b r4, @r5
    mov #0x1A, r2
    mov.l .L_pool_0602B220, r3
    mov.b r2, @r3
.L_0602B158:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_0602B158
    mov.l .L_save_names_0602B224, r5
    mov.l .L_backup_delete_0602B228, r3
    jmp @r3
    mov #0x1, r4
