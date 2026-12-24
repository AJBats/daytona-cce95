/* FUN_0600B0A6: CCE's 0600B0A6-0600B0BD */
    .global FUN_0600B0A6
FUN_0600B0A6:
    mov r4, r1
    mov.w .L_wpool_0600B0DC, r0
    sts.l pr, @-r15
    mov.l .L_DAT_06013620_0600B0F8, r3
    mov.l @r3, r2
    mov.l .L_FUN_06008E88_0600B0FC, r3
    add r0, r2
    jsr @r3
    mov #0xC, r0
    lds.l @r15+, pr
    rts
    nop
