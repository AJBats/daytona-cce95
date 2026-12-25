/* FUN_06029930: CCE's 06029930-06029955
 * Nothing in the program leads here. */
    .global FUN_06029930
FUN_06029930:
    mov.l .L_pool_06029A30, r5
    mov #0x1, r4
.L_06029934:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_06029934
    mov #0x1A, r2
    mov.l .L_pool_06029A34, r3
    mov.b r4, @r5
    mov.b r2, @r3
.L_06029946:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06029946
    mov.l .L_ghost_name_06029A40, r5
    mov.l .L_unused_backup_delete_06029A3C, r3
    jmp @r3
    mov #0x1, r4
