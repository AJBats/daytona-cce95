/* FUN_0600ABC0: CCE's 0600ABC0-0600AC03
 * Nothing in the program leads here. */
    .global FUN_0600ABC0
FUN_0600ABC0:
    sts.l pr, @-r15
    mov r4, r1
    add #-0x4, r15
    tst r1, r1
    mov.l r4, @r15
    bf .L_0600ABD8
    bsr FUN_0600B388
    mov #-0xB, r4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600ABD8:
    bsr FUN_0600B388
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600ABEA
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600ABEA:
    mov.l @r15, r0
    mov.l @(8, r0), r1
    tst r1, r1
    bf .L_0600ABFA
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600ABFA:
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
