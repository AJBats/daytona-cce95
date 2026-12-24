/* FUN_0600ACE8: CCE's 0600ACE8-0600ADB3 */
    .global FUN_0600ACE8
FUN_0600ACE8:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    add #-0x4, r15
    bf .L_0600AD00
    bsr FUN_0600B388
    mov #-0xB, r4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD00:
    mov.l @(8, r14), r0
    tst r0, r0
    bt .L_0600AD96
    mov.l .L_DAT_06013628_0600AD7C, r3
    mov.l @r3, r0
    cmp/eq #0x1, r0
    bf .L_0600AD28
    mov r15, r5
    mov.l .L_FUN_0600D5B0_0600AD80, r1
    jsr @r1
    mov r14, r4
    mov.l .L_DAT_06013628_0600AD7C, r3
    mov.l @r3, r0
    cmp/eq #0x1, r0
    bf .L_0600AD28
    mov.l @(8, r14), r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD28:
    mov.l @(8, r14), r0
    cmp/eq #-0x1, r0
    bf .L_0600AD3A
    bsr FUN_0600ACBE
    mov r14, r4
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD3A:
    bsr FUN_0600B6C6
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AD4E
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AD4E:
    mov #0x5C, r0
    mov.l @(r0, r14), r1
    tst r1, r1
    bt .L_0600AD96
    bsr FUN_0600B75E
    mov r14, r4
    cmp/eq #0x6, r0
    bf/s .L_0600AD96
    mov r0, r4
    bsr FUN_0600B6C6
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AD84
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_FUN_0600D30A_0600AD74:
    .4byte FUN_0600D30A
.L_FUN_0600E048_0600AD78:
    .4byte FUN_0600E048
.L_DAT_06013628_0600AD7C:
    .4byte DAT_06013628
.L_FUN_0600D5B0_0600AD80:
    .4byte FUN_0600D5B0
.L_0600AD84:
    bsr FUN_0600B93A
    mov r14, r4
    tst r0, r0
    bt .L_0600AD96
    mov #0x0, r4
    mov.l r4, @(4, r14)
    mov.l r4, @(8, r14)
    bsr FUN_0600B450
    mov r14, r4
.L_0600AD96:
    bsr FUN_0600B388
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600ADAA
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600ADAA:
    mov.l @(8, r14), r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
