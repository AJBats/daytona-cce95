/* FUN_06029956: CCE's 06029956-0602997B
 * Nothing in the program leads here. */
    .global FUN_06029956
FUN_06029956:
    mov #0x1, r4
    mov.l .L_pool_06029A30, r5
.L_0602995A:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_0602995A
    mov.b r4, @r5
    mov #0x1A, r2
    mov.l .L_pool_06029A34, r3
    mov.b r2, @r3
.L_0602996C:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_0602996C
    mov.l .L_save_names_06029A38, r5
    mov.l .L_unused_backup_delete_06029A3C, r3
    jmp @r3
    mov #0x1, r4
