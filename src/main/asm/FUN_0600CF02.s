/* FUN_0600CF02: CCE's 0600CF02-0600CF1D */
    .global FUN_0600CF02
FUN_0600CF02:
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    add #-0x8, r15
    mov.l r5, @(4, r15)
    mov r15, r5
    bsr FUN_0600CD62
    mov #0x4, r6
    mov.l r0, @r8
    mov.l @r15, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r8
