/* FUN_06044FDC: CCE's 06044FDC-06044FEF */
    .global FUN_06044FDC
FUN_06044FDC:
    mov.l @(8, r4), r0
    mov.l @(24, r4), r1
    mov.l @(40, r4), r2
    neg r0, r0
    neg r1, r1
    neg r2, r2
    mov.l r0, @(8, r4)
    mov.l r1, @(24, r4)
    rts
    mov.l r2, @(44, r4)
