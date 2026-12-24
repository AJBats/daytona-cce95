/* FUN_0601925C: CCE's 0601925C-06019279 */
    .global FUN_0601925C
FUN_0601925C:
    mov.l .L_pool_0601939C, r3
    mov #0x0, r4
    mov.l .L_DAT_06013361_060193A0, r2
    mov.w r4, @r3
    mov.b r4, @r2
    mov #0x1, r3
    mov.l .L_DAT_0601335D_060193A8, r0
    mov.l .L_DAT_06013360_060193A4, r1
    mov.l .L_DAT_0601335E_060193AC, r2
    mov.b r4, @r1
    mov.b r3, @r0
    mov.b r4, @r2
    mov.l .L_DAT_0601335F_060193B0, r3
    rts
    mov.b r4, @r3
