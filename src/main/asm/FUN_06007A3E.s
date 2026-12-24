/* FUN_06007A3E: CCE's 06007A3E-06007A73 */
    .global FUN_06007A3E
FUN_06007A3E:
    sts.l pr, @-r15
    mov.w .L_wpool_06007AD0, r3
    add #-0x10, r15
    mov.w .L_wpool_06007AD2, r4
    mov.b r3, @r15
    mov r4, r0
    mov.b r0, @(2, r15)
    mov r4, r0
    mov r15, r4
    mov.b r0, @(3, r15)
    bsr FUN_0600784A
    nop
    mov #0x1F, r0
    mov.w .L_wpool_06007AD4, r2
    mov r15, r4
    mov.b r2, @r15
    mov.b r0, @(2, r15)
    mov #0xF, r0
    mov.b r0, @(3, r15)
    bsr FUN_0600784A
    nop
    bsr FUN_060078BC
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
