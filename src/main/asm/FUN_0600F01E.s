/* FUN_0600F01E: CCE's 0600F01E-0600F057 */
    .global FUN_0600F01E
FUN_0600F01E:
    sts.l pr, @-r15
    mov.l .L_DAT_060136EC_0600F094, r3
    mov.l @r3, r0
    mov.l @(52, r0), r0
    cmp/eq #-0x1, r0
    bf .L_0600F030
    lds.l @r15+, pr
    rts
    mov #-0x7, r0
.L_0600F030:
    mov.l .L_FUN_06009EBA_0600F098, r3
    jsr @r3
    nop
    mov r0, r4
    mov.l .L_DAT_060136EC_0600F094, r3
    mov #-0x1, r1
    mov.l @r3, r2
    tst r4, r4
    bt/s .L_0600F04A
    mov.l r1, @(52, r2)
    lds.l @r15+, pr
    rts
    mov #-0xA, r0
.L_0600F04A:
    mov.l .L_FUN_060100B8_0600F09C, r3
    jsr @r3
    nop
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
