/* FUN_0600B450: CCE's 0600B450-0600B49B */
    .global FUN_0600B450
FUN_0600B450:
    sts.l pr, @-r15
    tst r4, r4
    bt .L_0600B496
    bsr FUN_0600B3D8
    nop
    cmp/eq #-0x1, r0
    bt/s .L_0600B496
    mov r0, r4
    mov.l .L_DAT_06013620_0600B548, r3
    mov #0x60, r0
    mov.l @r3, r5
    add #0x34, r5
    mov.l @(r0, r5), r2
    add #-0x1, r2
    mov.l r2, @(r0, r5)
    mov r2, r6
    cmp/ge r6, r4
    bt .L_0600B48C
.L_0600B474:
    mov r5, r7
    mov r4, r3
    shll2 r3
    add r7, r3
    mov r4, r0
    add #0x1, r0
    shll2 r0
    add #0x1, r4
    mov.l @(r0, r7), r2
    cmp/ge r6, r4
    mov.l r2, @r3
    bf .L_0600B474
.L_0600B48C:
    shll2 r4
    mov r5, r2
    add r2, r4
    mov #0x0, r3
    mov.l r3, @r4
.L_0600B496:
    lds.l @r15+, pr
    rts
    nop
