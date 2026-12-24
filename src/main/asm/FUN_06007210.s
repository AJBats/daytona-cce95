/* FUN_06007210: CCE's 06007210-06007273
 * Nothing in the program leads here. */
    .global FUN_06007210
FUN_06007210:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_FUN_06009A38_06007270, r14
    add #-0x4, r15
.L_06007218:
    mov r15, r4
    jsr @r14
    mov #0x0, r5
    mov.l @r15, r0
    cmp/eq #0x1, r0
    bt .L_06007218
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600722C:
    .2byte 0x58E0
.L_wpool_0600722E:
    .2byte 0x0100
.L_wpool_06007230:
    .2byte 0x3000
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013358_06007234:
    .4byte DAT_06013358
.L_pool_06007238:
    .4byte 0x25D00000
.L_pool_0600723C:
    .4byte 0x25D00002
.L_pool_06007240:
    .4byte 0x25D00004
.L_pool_06007244:
    .4byte 0x25D00008
.L_pool_06007248:
    .4byte 0x00008000
.L_pool_0600724C:
    .4byte 0x25C00000
.L_DAT_06011F89_06007250:
    .4byte DAT_06011F89
.L_pool_06007254:
    .4byte 0x25D00006
.L_pool_06007258:
    .4byte 0x0000FFF7
.L_pool_0600725C:
    .4byte 0x0601B000
.L_DAT_06013330_06007260:
    .4byte DAT_06013330
.L_pool_06007264:
    .4byte 0x0000C000
.L_FUN_06009938_06007268:
    .4byte FUN_06009938
.L_FUN_0600998C_0600726C:
    .4byte FUN_0600998C
.L_FUN_06009A38_06007270:
    .4byte FUN_06009A38
