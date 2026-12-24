/* FUN_0600A534: CCE's 0600A534-0600A581 */
    .global FUN_0600A534
FUN_0600A534:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_06013620_0600A618, r12
    mov.w .L_wpool_0600A612, r3
    mov.l @r12, r14
    mov.l .L_FUN_0600DC24_0600A61C, r11
    add r3, r14
    bra .L_0600A56E
    mov #0x0, r13
.L_0600A54C:
    mov.l @r14, r0
    cmp/eq #0x1, r0
    bf .L_0600A568
    mov r14, r4
    add #0x6C, r4
    mov.l @(56, r4), r0
    cmp/eq #0x4, r0
    bf .L_0600A564
    mov.l .L_FUN_0600B1A4_0600A620, r5
    mov r14, r6
    jsr @r11
    mov r14, r4
.L_0600A564:
    bsr FUN_0600A62C
    mov r14, r4
.L_0600A568:
    mov.w .L_wpool_0600A614, r2
    add #0x1, r13
    add r2, r14
.L_0600A56E:
    mov.l @r12, r3
    mov.l @r3, r2
    cmp/ge r2, r13
    bf .L_0600A54C
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
