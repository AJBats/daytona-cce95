/* FUN_06047228: CCE's 06047228-06047239 */
    .global FUN_06047228
FUN_06047228:
    sts.l pr, @-r15
    bsr FUN_0604727C
    neg r8, r3
    mov.b @(154, gbr), r0
    add #0x1, r0
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
