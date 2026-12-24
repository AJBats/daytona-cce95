/* FUN_0600605E: CCE's 0600605E-0600609D */
    .global FUN_0600605E
FUN_0600605E:
    sts.l pr, @-r15
    mov.l .L_DAT_06011FB8_060060E8, r1
    mov.b @r1, r2
    tst r2, r2
    bt .L_06006098
    mov.l .L_FUN_0600A012_060060EC, r3
    jsr @r3
    nop
    mov r0, r4
    mov.l .L_DAT_06011FBA_060060F0, r2
    extu.w r4, r0
    tst #0x20, r0
    bt/s .L_06006098
    mov.w r4, @r2
    mov.l .L_DAT_060133F7_060060F4, r1
    mov.b @r1, r3
    tst r3, r3
    bt .L_06006090
    mov.l .L_FUN_06007FB4_060060F8, r3
    jsr @r3
    mov #0x1, r4
    mov.w .L_wpool_060060D6, r2
    mov.l .L_DAT_060133FA_060060FC, r3
    bra .L_06006098
    mov.w r2, @r3
.L_06006090:
    mov.l .L_FUN_06009738_06006100, r3
    mov #0x1, r4
    jmp @r3
    lds.l @r15+, pr
.L_06006098:
    lds.l @r15+, pr
    rts
    nop
