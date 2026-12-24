/* FUN_06007940: CCE's 06007940-06007959 */
    .global FUN_06007940
FUN_06007940:
    mov.l .L_DAT_06010AB0_060079D8, r0
    extu.b r4, r4
    mov.l @r5+, r3
    shll2 r4
    mov.l @(r0, r4), r4
    mov.l r3, @r4
    mov.l @r5+, r3
    mov.l r3, @(4, r4)
    mov.l @r5+, r3
    mov.l r3, @(8, r4)
    mov.l @r5, r2
    rts
    mov.l r2, @(12, r4)
