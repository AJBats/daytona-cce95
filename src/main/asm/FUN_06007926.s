/* FUN_06007926: CCE's 06007926-0600793F */
    .global FUN_06007926
FUN_06007926:
    mov #0x2, r3
    sts.l pr, @-r15
    mov r4, r0
    add #-0x10, r15
    mov r15, r4
    mov.b r3, @r15
    mov.b r0, @(2, r15)
    bsr FUN_0600784A
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
