/* FUN_06009FDA: CCE's 06009FDA-0600A00B
 * Nothing in the program leads here. */
    .global FUN_06009FDA
FUN_06009FDA:
    mov #0x12, r3
    mov.l r14, @-r15
    mov r4, r0
    mov.l r13, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov r14, r5
    mov.l r13, @r14
    mov.l r13, @(4, r14)
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov.l .L_FUN_0600C9C4_0600A008, r3
    jsr @r3
    mov r13, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600A004:
    .2byte 0x00FF
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600C9C4_0600A008:
    .4byte FUN_0600C9C4
