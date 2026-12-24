/* FUN_06019476: CCE's 06019476-0601948D */
    .global FUN_06019476
FUN_06019476:
    mov #0x2, r2
    mov.l .L_pool_06019494, r1
    mov #0x0, r3
    mov.l .L_DAT_06013360_060194D8, r0
    mov #0x1, r4
    mov.w r2, @r1
    mov.b r3, @r0
    mov.l .L_DAT_0601335D_060194AC, r3
    mov.b r4, @r3
    mov.l .L_DAT_0601335E_060194DC, r2
    rts
    mov.b r4, @r2
