/* FUN_060097F8: CCE's 060097F8-06009837 */
    .global FUN_060097F8
FUN_060097F8:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_FUN_0600A012_06009834, r3
    mov.l r4, @r15
    jsr @r3
    nop
    mov.l @r15, r2
    add #0x4, r15
    lds.l @r15+, pr
    and r2, r0
    tst r0, r0
    movt r0
    rts
    xor #0x1, r0
.L_wpool_06009814:
    .2byte 0xFF0F
    .2byte 0xFFFF
    .balign 4
.L_pool_06009818:
    .4byte 0x06000340
.L_pool_0600981C:
    .4byte 0x0000BFFF
.L_pool_06009820:
    .4byte 0x06000CCC
.L_pool_06009824:
    .4byte 0x0600026C
.L_pool_06009828:
    .4byte 0x0600029C
.L_pool_0600982C:
    .4byte 0x06000320
.L_FUN_06009DC6_06009830:
    .4byte FUN_06009DC6
.L_FUN_0600A012_06009834:
    .4byte FUN_0600A012
