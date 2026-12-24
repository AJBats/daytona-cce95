/* FUN_0600B41C: CCE's 0600B41C-0600B44F */
    .global FUN_0600B41C
FUN_0600B41C:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r4, @r15
    bsr FUN_0600B3D8
    nop
    cmp/eq #-0x1, r0
    bf/s .L_0600B448
    mov r0, r4
    mov.l .L_DAT_06013620_0600B548, r3
    mov #0x60, r0
    mov.l @r3, r4
    add #0x34, r4
    mov.l @(r0, r4), r2
    mov r4, r1
    shll2 r2
    add r1, r2
    mov.l @r15, r1
    mov #0x60, r0
    mov.l r1, @r2
    mov.l @(r0, r4), r2
    add #0x1, r2
    mov.l r2, @(r0, r4)
.L_0600B448:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
