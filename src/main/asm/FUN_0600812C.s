/* FUN_0600812C: CCE's 0600812C-0600813D */
    .global FUN_0600812C
FUN_0600812C:
    sts.l pr, @-r15
    mov.l .L_FUN_06008978_060081EC, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_DAT_06011AB4_060081F0, r4
    mov #0x10, r5
    mov.l .L_FUN_060089A6_060081F4, r2
    jmp @r2
    lds.l @r15+, pr
