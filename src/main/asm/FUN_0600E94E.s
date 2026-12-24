/* FUN_0600E94E: CCE's 0600E94E-0600E989 */
    .global FUN_0600E94E
FUN_0600E94E:
    mov r4, r5
    mov.l .L_FUN_0600EEBA_0600E9D4, r3
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r4, @r15
    mov.l @(28, r5), r5
    jsr @r3
    mov.l @(12, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600E96C
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E96C:
    mov.l .L_FUN_0600F6AE_0600E9D8, r3
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600E980
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E980:
    mov #0x1, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
