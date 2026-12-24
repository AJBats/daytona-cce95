/* FUN_0600B864: CCE's 0600B864-0600B8AB */
    .global FUN_0600B864
FUN_0600B864:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    add #0x1C, r4
    mov.l @r4, r0
    tst r0, r0
    bf .L_0600B87C
    mov.l .L_FUN_0600DDAA_0600B8A8, r3
    jsr @r3
    mov r14, r4
    bra .L_0600B886
    nop
.L_0600B87C:
    mov #0x54, r0
    mov #0x0, r3
    mov.l r5, @(r0, r14)
    mov #0x58, r0
    mov.l r3, @(r0, r14)
.L_0600B886:
    mov #0x0, r2
    mov #0x50, r0
    mov.l r2, @(r0, r14)
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600B892:
    .2byte 0x00B4
    .balign 4
.L_FUN_0600DB9A_0600B894:
    .4byte FUN_0600DB9A
.L_FUN_0600D542_0600B898:
    .4byte FUN_0600D542
.L_FUN_0600D4D0_0600B89C:
    .4byte FUN_0600D4D0
.L_FUN_0600A4C4_0600B8A0:
    .4byte FUN_0600A4C4
.L_FUN_06008E60_0600B8A4:
    .4byte FUN_06008E60
.L_FUN_0600DDAA_0600B8A8:
    .4byte FUN_0600DDAA
