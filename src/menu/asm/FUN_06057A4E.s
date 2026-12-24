/* FUN_06057A4E: CCE's 06057A4E-06057A5F */
    .global FUN_06057A4E
FUN_06057A4E:
    mov.l .L_DAT_0605794C_06057A7C, r2
    mov.l .L_pool_06057A78, r1
    mov.l @r2, r3
    mov.l .L_pool_06057A88, r2
    mov.l r3, @r1
    mov.l .L_DAT_06057950_06057A84, r3
    mov.l @r3, r0
    rts
    mov.l r0, @r2
