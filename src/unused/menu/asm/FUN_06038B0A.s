/* FUN_06038B0A: CCE's 06038B0A-06038B1F
 * Nothing in the program leads here. */
    .global FUN_06038B0A
FUN_06038B0A:
    sts.l pr, @-r15
    bsr FUN_06038ADC
    nop
    mov.l .L_pool_06038B88, r0
    cmp/gt r4, r0
    bt .L_06038B18
    mov r0, r4
.L_06038B18:
    lds.l @r15+, pr
    rts
    nop
    nop
