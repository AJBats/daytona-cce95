/* FUN_06007C90: CCE's 06007C90-06007CB3 */
    .global FUN_06007C90
FUN_06007C90:
    sts.l pr, @-r15
    extu.b r4, r5
    mov.w .L_wpool_06007D5A, r3
    add #-0x10, r15
    mov.b r3, @r15
    mov r15, r4
    mov.l .L_DAT_06011A76_06007D60, r3
    add r3, r5
    mov.b @r5, r0
    mov.b r0, @(2, r15)
    mov.b @r5, r0
    mov.b r0, @(3, r15)
    bsr FUN_0600784A
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
