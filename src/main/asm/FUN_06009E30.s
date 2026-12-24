/* FUN_06009E30: CCE's 06009E30-06009E6F
 * Nothing in the program leads here. */
    .global FUN_06009E30
FUN_06009E30:
    mov.l r14, @-r15
    mov #0x5, r3
    mov.l .L_FUN_0600C9C4_06009E68, r2
    mov #0x0, r14
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r5
    mov.l r14, @r5
    mov.l r14, @(4, r5)
    mov.b r3, @r5
    jsr @r2
    mov r14, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_06009E50:
    .2byte 0x0081
.L_wpool_06009E52:
    .2byte 0x2904
    .balign 4
.L_FUN_0600C9C0_06009E54:
    .4byte FUN_0600C9C0
.L_pool_06009E58:
    .4byte 0x00FFFFFF
.L_FUN_0600A062_06009E5C:
    .4byte FUN_0600A062
.L_FUN_0600CA8E_06009E60:
    .4byte FUN_0600CA8E
.L_FUN_0600A044_06009E64:
    .4byte FUN_0600A044
.L_FUN_0600C9C4_06009E68:
    .4byte FUN_0600C9C4
.L_FUN_0600A032_06009E6C:
    .4byte FUN_0600A032
