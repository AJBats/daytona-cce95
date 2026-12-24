/* FUN_06005B20: CCE's 06005B20-06005B5D
 * Nothing in the program leads here. */
    .global FUN_06005B20
FUN_06005B20:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_060131B8_06005BF8, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_06005B58
    mov.l .L_FUN_0600AC04_06005C04, r2
    jsr @r2
    nop
    mov r0, r14
    cmp/pz r14
    bt .L_06005B58
    mov.l .L_FUN_06006888_06005BC4, r2
    mov #0x9, r5
    jsr @r2
    mov #0xA, r4
    mov.l .L_DAT_06010AF4_06005C08, r4
    mov.l .L_FUN_0600689E_06005BC0, r3
    jsr @r3
    mov r0, r5
    mov.l .L_FUN_06006888_06005BC4, r2
    mov #0xA, r5
    jsr @r2
    mov #0xE, r4
    mov.l .L_FUN_060068B8_06005BEC, r3
    mov r0, r5
    jsr @r3
    mov r14, r4
.L_06005B58:
    lds.l @r15+, pr
    bra FUN_06005B5E
    mov.l @r15+, r14
