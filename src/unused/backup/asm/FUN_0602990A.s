/* FUN_0602990A: CCE's 0602990A-0602992F
 * Nothing in the program leads here. */
    .global FUN_0602990A
FUN_0602990A:
    mov #0x1, r4
    mov.l .L_pool_06029A30, r5
.L_0602990E:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_0602990E
    mov.b r4, @r5
    mov #0x1A, r2
    mov.l .L_pool_06029A34, r3
    mov.b r2, @r3
.L_06029920:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06029920
    mov.l .L_save_names_06029A38, r5
    mov.l .L_unused_backup_delete_06029A3C, r3
    jmp @r3
    mov #0x0, r4
