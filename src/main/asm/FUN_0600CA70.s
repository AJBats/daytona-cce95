/* FUN_0600CA70: CCE's 0600CA70-0600CA8D */
    .global FUN_0600CA70
FUN_0600CA70:
    mov.b @r4, r3
    mov.b r3, @r5
    mov.b @(1, r4), r0
    mov.b r0, @(4, r5)
    mov.b @(2, r4), r0
    mov.b r0, @(5, r5)
    mov.b @(3, r4), r0
    mov.b r0, @(6, r5)
    mov.b @(4, r4), r0
    mov.b r0, @(7, r5)
    mov.l .L_pool_0600CAB4, r3
    mov.l @(4, r4), r2
    and r3, r2
    rts
    mov.l r2, @(8, r5)
