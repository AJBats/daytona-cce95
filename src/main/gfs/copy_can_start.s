/* copy_can_start: CCE's 0600D9FC-0600DA4D
 * Asks the way of copying whether it is ready. */
    .global copy_can_start
copy_can_start:
    mov.l r14, @-r15
    mov.l @(56, r4), r14
    mov.l @(16, r4), r4
    mov r14, r0
    cmp/eq #0x0, r0
    bt/s .L_0600DA18
    mov.l @r4, r5
    cmp/eq #0x4, r0
    bt .L_0600DA12
    bra .L_0600DA36
    nop
.L_0600DA12:
    mov #0x1, r0
    rts
    mov.l @r15+, r14
.L_0600DA18:
    mov.l .L_pool_0600DBA8, r4
    and r5, r4
    mov.l .L_pool_0600DBAC, r3
    cmp/hs r3, r4
    bf .L_0600DA28
    mov.l .L_pool_0600DBB0, r1
    cmp/hs r1, r4
    bf .L_0600DA34
.L_0600DA28:
    mov.l .L_pool_0600DBB4, r3
    cmp/hs r3, r4
    bf .L_0600DA36
    mov.l .L_pool_0600DBB8, r1
    cmp/hs r1, r4
    bt .L_0600DA36
.L_0600DA34:
    mov #0x3, r14
.L_0600DA36:
    mov r14, r0
    mov.l .L_copy_can_start_routines_0600DBBC, r1
    mov r14, r3
    shll r0
    add r3, r0
    shll2 r0
    exts.b r0, r0
    mov.l @(r0, r1), r0
    jmp @r0
    mov.l @r15+, r14
FUN_0600DA4A:
    rts
    mov.l @r15+, r14
