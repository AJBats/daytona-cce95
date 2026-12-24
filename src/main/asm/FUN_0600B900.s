/* FUN_0600B900: CCE's 0600B900-0600B931 */
    .global FUN_0600B900
FUN_0600B900:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    add #-0x4, r15
    bt .L_0600B92A
    mov r14, r4
    add #0xC, r4
    mov r4, r3
    add #0x1C, r3
    mov.l r3, @r15
    bsr FUN_0600B450
    mov r14, r4
    bsr FUN_0600B2F6
    mov r14, r4
    mov.l @r15, r4
    mov.l .L_FUN_0600E564_0600B9F4, r3
    add #0x4, r15
    lds.l @r15+, pr
    jmp @r3
    mov.l @r15+, r14
.L_0600B92A:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
