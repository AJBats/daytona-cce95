/* FUN_0600E694: CCE's 0600E694-0600E6E3 */
    .global FUN_0600E694
FUN_0600E694:
    sts.l pr, @-r15
    mov #0x0, r3
    mov.l .L_pool_0600E7DC, r6
    add #-0x8, r15
    mov.l .L_FUN_0600EF72_0600E7E0, r2
    mov r3, r5
    mov.l r4, @(4, r15)
    mov.l r3, @-r15
    mov.l @(8, r15), r4
    mov r15, r7
    add #0x4, r7
    jsr @r2
    mov.l @(4, r4), r4
    mov r0, r4
    tst r4, r4
    bt/s .L_0600E6BE
    add #0x4, r15
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_0600E6BE:
    mov.l .L_FUN_0600F6AE_0600E7C8, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E6D0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_0600E6D0:
    mov.l @r15, r3
    cmp/pz r3
    bt .L_0600E6DA
    mov #0x0, r1
    mov.l r1, @r15
.L_0600E6DA:
    mov.l @r15, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
