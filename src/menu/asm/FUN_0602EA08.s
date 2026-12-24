/* FUN_0602EA08: CCE's 0602EA08-0602EA4D */
    .global FUN_0602EA08
FUN_0602EA08:
    sts.l pr, @-r15
    mov #0x4, r1
    mov.l .L_pool_0602EB34, r5
    mov #0x15, r7
    mov.w .L_wpool_0602EB2A, r3
    add #-0x4, r15
    mov.l .L_pool_0602EB30, r2
    mov.b r4, @r15
    mov.l r3, @-r15
    mov #0x25, r3
    mov.l .L_pool_0602EB38, r4
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_FUN_0602991C_0602EB3C, r2
    jsr @r2
    mov #0x31, r6
    add #0x10, r15
    mov.b @r15, r4
    bsr FUN_0602E700
    nop
    mov.l .L_pool_0602EB40, r2
    bsr FUN_0602E80A
    mov.b @r2, r4
    mov.l .L_DAT_06042369_0602EB44, r3
    mov.b @r3, r0
    cmp/eq #0xB, r0
    bf .L_0602EA46
    add #0x4, r15
    bra FUN_0602E658
    lds.l @r15+, pr
.L_0602EA46:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
