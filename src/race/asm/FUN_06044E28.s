/* FUN_06044E28: CCE's 06044E28-06044E3B */
    .global FUN_06044E28
FUN_06044E28:
    sts.l pr, @-r15
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    bsr FUN_06044E3C
    mov r15, r5
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
