/* FUN_0600A4C4: CCE's 0600A4C4-0600A533 */
    .global FUN_0600A4C4
FUN_0600A4C4:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_06013620_0600A524, r3
    add #-0x4, r15
    mov.w .L_wpool_0600A518, r2
    mov.l r5, @r15
    mov.l @r3, r14
    add r2, r14
    mov.l @(8, r14), r0
    tst r0, r0
    bt .L_0600A4E4
    cmp/pz r4
    bf .L_0600A4E4
    mov.l @(12, r14), r0
    cmp/ge r0, r4
    bf .L_0600A4EE
.L_0600A4E4:
    mov #-0xA, r4
    add #0x4, r15
    lds.l @r15+, pr
    bra FUN_0600B388
    mov.l @r15+, r14
.L_0600A4EE:
    mov.l @r14, r0
    cmp/eq #0x1, r0
    bf .L_0600A4FE
    mov.l .L_FUN_0600CB80_0600A528, r3
    jsr @r3
    mov.l @(8, r14), r5
    bra .L_0600A504
    nop
.L_0600A4FE:
    mov.l .L_FUN_0600CB72_0600A52C, r3
    jsr @r3
    mov.l @(8, r14), r5
.L_0600A504:
    mov.l @r15, r4
    mov r0, r5
    mov.l .L_FUN_06008F54_0600A530, r3
    jsr @r3
    mov #0xC, r6
    mov #0x0, r4
    add #0x4, r15
    lds.l @r15+, pr
    bra FUN_0600B388
    mov.l @r15+, r14
.L_wpool_0600A518:
    .2byte 0x0098
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600CB1E_0600A51C:
    .4byte FUN_0600CB1E
.L_FUN_0600B388_0600A520:
    .4byte FUN_0600B388
.L_DAT_06013620_0600A524:
    .4byte DAT_06013620
.L_FUN_0600CB80_0600A528:
    .4byte FUN_0600CB80
.L_FUN_0600CB72_0600A52C:
    .4byte FUN_0600CB72
.L_FUN_06008F54_0600A530:
    .4byte FUN_06008F54
