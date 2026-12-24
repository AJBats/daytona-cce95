/* FUN_06007A08: CCE's 06007A08-06007A3D */
    .global FUN_06007A08
FUN_06007A08:
    mov.l r14, @-r15
    mov #0x2, r0
    mov.l .L_DAT_06011A72_06007ADC, r3
    extu.b r4, r14
    mov.w .L_wpool_06007ACE, r2
    shll r14
    sts.l pr, @-r15
    add r3, r14
    add #-0x10, r15
    mov r15, r4
    mov.b r2, @r15
    mov.b r0, @(2, r15)
    mov.b @r14+, r0
    mov.b r0, @(3, r15)
    bsr FUN_0600784A
    nop
    mov #0x3, r0
    mov r15, r4
    mov.b r0, @(2, r15)
    mov.b @r14, r0
    mov.b r0, @(3, r15)
    bsr FUN_0600784A
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
