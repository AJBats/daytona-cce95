/* FUN_060457A8: CCE's 060457A8-060457B7 */
    .global FUN_060457A8
FUN_060457A8:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    bsr FUN_060459C4
    mov.l r6, @-r15
    mov.l @r15+, r0
    bra FUN_060457E4
    mov.w r0, @(148, gbr)
