/* FUN_06048050: CCE's 06048050-0604805B */
    .global FUN_06048050
FUN_06048050:
    sts.l pr, @-r15
    bsr FUN_0604805C
    nop
    lds.l @r15+, pr
    rts
    mov r5, r0
