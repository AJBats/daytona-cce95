/* FUN_0600C5CC: CCE's 0600C5CC-0600C5E7 */
    .global FUN_0600C5CC
FUN_0600C5CC:
    mov.l .L_DAT_0601364C_0600C67C, r2
    mov.b @r2, r3
    mov.l .L_DAT_06013654_0600C670, r0
    extu.b r3, r3
    mov.l @r0, r1
    add #0x2, r3
    mul.l r1, r3
    mov r4, r0
    mov.l .L_DAT_06013660_0600C680, r1
    sts macl, r3
    mov.l @r1, r2
    add r2, r3
    rts
    mov.b r0, @(1, r3)
