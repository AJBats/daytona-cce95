/* FUN_0603F5D0: CCE's 0603F5D0-0603F5E7 */
    .global FUN_0603F5D0
FUN_0603F5D0:
    sts.l pr, @-r15
    mov r5, r1
    mov.l .L_pool_0603F5E0, r3
    jsr @r3
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0603F5E0:
    .4byte 0x060095F0
    .byte 0x25, 0xC1, 0x80, 0x00
