/* FUN_06007900: CCE's 06007900-06007925 */
    .global FUN_06007900
FUN_06007900:
    sts.l pr, @-r15
    mov #0x1, r3
    add #-0x10, r15
    mov r4, r0
    mov.b r3, @r15
    mov r15, r4
    mov.b r0, @(2, r15)
    mov r5, r0
    mov.b r0, @(3, r15)
    mov r6, r0
    mov.b r0, @(4, r15)
    mov #0x0, r0
    mov.b r0, @(5, r15)
    bsr FUN_0600784A
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
