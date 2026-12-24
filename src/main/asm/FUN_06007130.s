/* FUN_06007130: CCE's 06007130-0600715F */
    .global FUN_06007130
FUN_06007130:
    mov.l .L_DAT_06013358_06007234, r5
    mov #0x0, r4
    mov.l .L_pool_06007238, r2
    mov.w r4, @r5
    mov.w @r5, r3
    mov.w r3, @r2
    mov.l .L_pool_0600723C, r1
    mov #0x2, r3
    mov.l .L_pool_06007240, r0
    add #0x6, r2
    mov.w r4, @r1
    mov.w r3, @r0
    mov.w r4, @r2
    add #0x6, r0
    mov.l .L_pool_06007244, r3
    mov.w r4, @r3
    mov.w .L_wpool_0600722C, r1
    mov.w r1, @r0
    mov.l .L_pool_06007248, r2
    mov.l .L_pool_0600724C, r1
    mov.l .L_DAT_06011F89_06007250, r3
    mov.w r2, @r1
    rts
    mov.b r4, @r3
