/* FUN_0600A6E6: CCE's 0600A6E6-0600A731 */
    .global FUN_0600A6E6
FUN_0600A6E6:
    tst r4, r4
    sts.l pr, @-r15
    add #-0x4, r15
    bf .L_0600A6F6
    mov #-0xB, r4
    add #0x4, r15
    bra FUN_0600B388
    lds.l @r15+, pr
.L_0600A6F6:
    add #0xC, r4
    mov.l .L_DAT_06013620_0600A844, r3
    mov r4, r5
    mov.l @r3, r2
    add #0x1C, r5
    mov.l @r5, r1
    add #0x4, r2
    shll2 r1
    shll2 r1
    add r2, r1
    mov r1, r2
    mov.l r1, @r15
    mov.l @(12, r2), r1
    jsr @r1
    nop
    mov.l r0, @r15
    bsr FUN_0600B388
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A728
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_0600A728:
    mov.l @r15, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
