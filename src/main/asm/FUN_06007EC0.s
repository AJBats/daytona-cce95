/* FUN_06007EC0: CCE's 06007EC0-06007ECF */
    .global FUN_06007EC0
FUN_06007EC0:
    sts.l pr, @-r15
    mov.l .L_pool_06007F60, r3
    mov.l .L_DAT_0601336E_06007F54, r2
    bsr FUN_06007ED0
    mov.w r3, @r2
    mov.l .L_FUN_06005760_06007F64, r3
    jmp @r3
    lds.l @r15+, pr
