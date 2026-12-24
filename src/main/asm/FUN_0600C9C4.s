/* FUN_0600C9C4: CCE's 0600C9C4-0600C9D5 */
    .global FUN_0600C9C4
FUN_0600C9C4:
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r6
    bsr FUN_0600C9D6
    mov #0x1, r7
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
