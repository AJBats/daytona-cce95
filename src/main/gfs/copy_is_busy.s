/* copy_is_busy: CCE's 0600DB10-0600DB6F
 * Asks the way of copying whether it still runs. */
    .global copy_is_busy
copy_is_busy:
    mov.l r14, @-r15
    mov.l @(56, r4), r14
    mov.l @(16, r4), r5
    mov r14, r0
    cmp/eq #0x0, r0
    bt/s .L_0600DB3A
    mov.l @r5, r5
    cmp/eq #0x4, r0
    bt .L_0600DB26
    bra .L_0600DB58
    nop
.L_0600DB26:
    mov.l @(16, r4), r0
    mov.l @(12, r0), r3
    cmp/pz r3
    bf .L_0600DB34
    mov #0x0, r0
    rts
    mov.l @r15+, r14
.L_0600DB34:
    mov #0x1, r0
    rts
    mov.l @r15+, r14
.L_0600DB3A:
    mov.l .L_pool_0600DBA8, r4
    mov.l .L_pool_0600DBAC, r2
    and r5, r4
    cmp/hs r2, r4
    bf .L_0600DB4A
    mov.l .L_pool_0600DBB0, r1
    cmp/hs r1, r4
    bf .L_0600DB56
.L_0600DB4A:
    mov.l .L_pool_0600DBB4, r2
    cmp/hs r2, r4
    bf .L_0600DB58
    mov.l .L_pool_0600DBB8, r1
    cmp/hs r1, r4
    bt .L_0600DB58
.L_0600DB56:
    mov #0x3, r14
.L_0600DB58:
    mov.l .L_copy_is_busy_routines_0600DBC8, r1
    mov r14, r0
    mov r14, r3
    shll r0
    add r3, r0
    shll2 r0
    exts.b r0, r0
    mov.l @(r0, r1), r0
    jmp @r0
    mov.l @r15+, r14
FUN_0600DB6C:
    rts
    mov.l @r15+, r14
