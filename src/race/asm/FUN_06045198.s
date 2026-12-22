/* FUN_06045198: CCE's 06045198-060451A9 */
    .global FUN_06045198
FUN_06045198:
    sts.l pr, @-r15
    mov.l r8, @-r15
    bsr FUN_060451BC
    mov r4, r8
    mov r4, r0
    mov.l @r15+, r8
    lds.l @r15+, pr
    rts
    nop
