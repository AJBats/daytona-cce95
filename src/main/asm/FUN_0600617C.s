/* FUN_0600617C: CCE's 0600617C-060061FF */
    .global FUN_0600617C
FUN_0600617C:
    mov.l .L_pool_0600627C, r5
    mov #0x0, r4
    mov.w .L_wpool_06006278, r7
    mov r4, r6
.L_06006184:
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x4, r5
    mov.l r4, @r5
    add #0x2, r6
    extu.w r6, r3
    cmp/ge r7, r3
    bf/s .L_06006184
    add #0x4, r5
    mov.l .L_DAT_06010B40_06006280, r5
    mov.l .L_pool_06006284, r7
    mov.l .L_pool_06006288, r6
    bra .L_060061E2
    nop
.L_060061D6:
    mov.w @r5, r2
    mov.w @(2, r5), r0
    extu.w r2, r2
    add r6, r2
    add #0x4, r5
    mov.w r0, @r2
.L_060061E2:
    mov.w @r5, r3
    extu.w r3, r3
    cmp/eq r7, r3
    bf .L_060061D6
    mov.l .L_pool_0600628C, r3
    mov.l .L_pool_06006290, r2
    mov.w r3, @r2
    mov.l .L_DAT_060131BC_06006294, r1
    mov #0x6, r2
    mov.l .L_DAT_060131C0_0600629C, r0
    mov.b r4, @r1
    mov.l .L_DAT_060131BE_06006298, r3
    mov.w r4, @r3
    rts
    mov.w r2, @r0
