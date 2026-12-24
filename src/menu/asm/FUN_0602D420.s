/* FUN_0602D420: CCE's 0602D420-0602D4B7 */
    .global FUN_0602D420
FUN_0602D420:
    sts.l pr, @-r15
    mov #0x7, r1
    mov.l .L_pool_0602D4A0, r5
    mov #0x4, r7
    mov.l .L_pool_0602D4AC, r4
    mov.w .L_wpool_0602D466, r3
    mov.l .L_pool_0602D4A8, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x3, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_FUN_0602991C_0602D4B0, r2
    jsr @r2
    mov #0x43, r6
    mov #0x7, r1
    mov.l .L_pool_0602D4A0, r5
    mov #0x4, r7
    mov.l .L_pool_0602D4B4, r4
    mov.w .L_wpool_0602D466, r3
    mov.l .L_pool_0602D4A8, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x3, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_FUN_0602991C_0602D4B0, r2
    jsr @r2
    mov #0x50, r6
    add #0x20, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602D462:
    .2byte 0x0200
.L_wpool_0602D464:
    .2byte 0x0100
.L_wpool_0602D466:
    .2byte 0x00F0
    .balign 4
.L_pool_0602D468:
    .4byte 0x00220000
.L_pool_0602D46C:
    .4byte 0x00231E04
.L_pool_0602D470:
    .4byte 0x00231E00
.L_pool_0602D474:
    .4byte 0x002327A4
.L_pool_0602D478:
    .4byte 0x25E20000
.L_FUN_06028D46_0602D47C:
    .4byte FUN_06028D46
.L_pool_0602D480:
    .4byte 0x25E64000
.L_FUN_06029032_0602D484:
    .4byte FUN_06029032
.L_FUN_06028808_0602D488:
    .4byte FUN_06028808
.L_FUN_06034B86_0602D48C:
    .4byte FUN_06034B86
.L_pool_0602D490:
    .4byte 0x06005876
.L_load_records_0602D494:
    .4byte load_records
.L_FUN_06032F98_0602D498:
    .4byte FUN_06032F98
.L_FUN_060356A6_0602D49C:
    .4byte FUN_060356A6
.L_pool_0602D4A0:
    .4byte 0x25E60000
.L_FUN_06028B80_0602D4A4:
    .4byte FUN_06028B80
.L_pool_0602D4A8:
    .4byte 0x25E09000
.L_pool_0602D4AC:
    .4byte 0x002C55C4
.L_FUN_0602991C_0602D4B0:
    .4byte FUN_0602991C
.L_pool_0602D4B4:
    .4byte 0x002C55EE
