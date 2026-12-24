/* FUN_0600E98A: CCE's 0600E98A-0600E9B1 */
    .global FUN_0600E98A
FUN_0600E98A:
    sts.l pr, @-r15
    mov.l .L_FUN_0600ED58_0600E9DC, r3
    add #-0x4, r15
    mov.l r4, @r15
    jsr @r3
    nop
    mov r0, r4
    cmp/pz r4
    bt .L_0600E9A4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E9A4:
    mov.l @r15, r3
    mov #0x1, r0
    mov.l r4, @(28, r3)
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
