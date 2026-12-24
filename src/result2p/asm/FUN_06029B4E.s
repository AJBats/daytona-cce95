/* FUN_06029B4E: CCE's 06029B4E-06029B83
 * Nothing in the program leads here. */
    .global FUN_06029B4E
FUN_06029B4E:
    exts.w r4, r2
    cmp/pz r2
    bt/s .L_06029B58
    exts.w r5, r2
    mov #0x0, r4
.L_06029B58:
    cmp/pz r2
    bt/s .L_06029B60
    exts.w r6, r2
    mov #0x0, r5
.L_06029B60:
    mov.w .L_wpool_06029C2A, r3
    cmp/gt r3, r2
    bf/s .L_06029B6A
    exts.w r7, r1
    mov r3, r6
.L_06029B6A:
    mov.w .L_wpool_06029C2C, r3
    cmp/gt r3, r1
    bf .L_06029B72
    mov r3, r7
.L_06029B72:
    mov.l .L_pool_06029C40, r1
    mov.l .L_pool_06029C44, r3
    mov.w r4, @r1
    mov.w r5, @r3
    add #0x6, r1
    mov.l .L_pool_06029C48, r2
    mov.w r6, @r2
    rts
    mov.w r7, @r1
