/* FUN_0600FCC4: CCE's 0600FCC4-0600FE9B */
    .global FUN_0600FCC4
FUN_0600FCC4:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #-0x1, r12
    mov.l .L_DAT_060136EC_0600FD6C, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r11
    mov.w .L_wpool_0600FD64, r1
    sts.l pr, @-r15
    mov.l .L_FUN_0600C8B8_0600FD68, r10
    add #-0x18, r15
    mov.l @r14, r0
    mov.l @(r0, r1), r0
    cmp/eq #0x1, r0
    bf/s .L_0600FD82
    mov #0x0, r13
    mov r15, r6
    add #0x8, r6
    mov r15, r5
    add #0x4, r5
    mov r15, r4
    jsr @r10
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600FD0C
    mov.l @r14, r3
    mov.w .L_wpool_0600FD64, r0
    mov.l r13, @(r0, r3)
    mov.l @r14, r3
    add #0x8, r0
    mov.l @(r0, r3), r2
    mov.l r12, @r2
    bra .L_0600FE8C
    mov #-0xB, r0
.L_0600FD0C:
    mov.l @r11, r3
    add #0x1, r3
    mov.l r3, @r11
    mov.l @r14, r4
    mov.w .L_wpool_0600FD66, r0
    mov.w @(r0, r4), r4
    tst r4, r4
    bt .L_0600FD32
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_0600FD32
    mov.l @r15, r2
    cmp/gt r4, r2
    bt .L_0600FD3E
    mov.l @(4, r15), r3
    mov.l @r15, r1
    add r3, r1
    cmp/ge r1, r4
    bt .L_0600FD3E
.L_0600FD32:
    mov #0x3, r2
    mov.w .L_wpool_0600FD64, r0
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
    bra .L_0600FD82
    nop
.L_0600FD3E:
    mov.l @r14, r5
    mov.w .L_wpool_0600FD66, r0
    mov.w @(r0, r5), r5
    mov.l .L_FUN_0600C890_0600FD70, r3
    jsr @r3
    mov #0x17, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FD74
    mov.l @r14, r3
    mov.w .L_wpool_0600FD64, r0
    mov.l r13, @(r0, r3)
    add #0x8, r0
    mov.l @r14, r3
    mov.l @(r0, r3), r2
    mov.l r12, @r2
    bra .L_0600FE8C
    mov #-0xB, r0
.L_wpool_0600FD62:
    .2byte 0x0348
.L_wpool_0600FD64:
    .2byte 0x0360
.L_wpool_0600FD66:
    .2byte 0x0364
    .balign 4
.L_FUN_0600C8B8_0600FD68:
    .4byte FUN_0600C8B8
.L_DAT_060136EC_0600FD6C:
    .4byte DAT_060136EC
.L_FUN_0600C890_0600FD70:
    .4byte FUN_0600C890
.L_0600FD74:
    mov.l @r11, r3
    add #0x1, r3
    mov.l r3, @r11
    mov #0x2, r3
    mov.w .L_wpool_0600FE6A, r0
    mov.l @r14, r2
    mov.l r3, @(r0, r2)
.L_0600FD82:
    mov.l @r14, r0
    mov.w .L_wpool_0600FE6A, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600FDE2
    mov.w .L_wpool_0600FE6C, r4
    bsr FUN_0601001A
    nop
    tst r0, r0
    bt .L_0600FDE2
    mov r15, r6
    add #0x8, r6
    mov r15, r5
    add #0x4, r5
    mov r15, r4
    jsr @r10
    nop
    mov r0, r4
    tst r4, r4
    bf .L_0600FDC8
    mov.l .L_DAT_060136EC_0600FE70, r2
    mov.w .L_wpool_0600FE6E, r0
    mov.l @r2, r3
    mov.w @(r0, r3), r1
    mov.l @r15, r3
    cmp/ge r3, r1
    bt .L_0600FDDA
    mov.l @(4, r15), r3
    mov.l @r15, r1
    mov.l @r2, r0
    add r3, r1
    mov.w .L_wpool_0600FE6E, r3
    mov.w @(r0, r3), r3
    cmp/gt r3, r1
    bt .L_0600FDDA
.L_0600FDC8:
    mov.l @r14, r3
    mov.w .L_wpool_0600FE6A, r0
    mov.l r13, @(r0, r3)
    add #0x8, r0
    mov.l @r14, r3
    mov.l @(r0, r3), r2
    mov.l r12, @r2
    bra .L_0600FE8C
    mov #-0xB, r0
.L_0600FDDA:
    mov #0x3, r2
    mov.w .L_wpool_0600FE6A, r0
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
.L_0600FDE2:
    mov.l @r14, r0
    mov.w .L_wpool_0600FE6A, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x3, r0
    bf .L_0600FE2C
    mov r15, r4
    add #0xC, r4
    bsr FUN_0600F0E6
    nop
    mov.l .L_DAT_060136E8_0600FE74, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_0600FE00
    bra .L_0600FE8C
    mov r4, r0
.L_0600FE00:
    mov.l @r14, r5
    mov.w .L_wpool_0600FE6E, r0
    mov.l @r14, r4
    mov.w @(r0, r5), r5
    mov.l .L_FUN_0600C868_0600FE78, r3
    add #0x2, r0
    jsr @r3
    mov.w @(r0, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FE1A
    bra .L_0600FE8C
    mov #0x1, r0
.L_0600FE1A:
    bsr FUN_060100B8
    nop
    mov.l @r11, r2
    mov.w .L_wpool_0600FE6A, r0
    add #0x1, r2
    mov.l r2, @r11
    mov #0x4, r2
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
.L_0600FE2C:
    mov.l @r14, r0
    mov.w .L_wpool_0600FE6A, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x4, r0
    bf .L_0600FE86
    mov.w .L_wpool_0600FE6C, r4
    bsr FUN_0601001A
    nop
    tst r0, r0
    bt .L_0600FE86
    mov.l @r14, r3
    mov r15, r6
    mov.w .L_wpool_0600FE6A, r0
    mov r15, r5
    add #0x8, r6
    add #0x4, r5
    mov r15, r4
    jsr @r10
    mov.l r13, @(r0, r3)
    mov r0, r4
    tst r4, r4
    bt .L_0600FE7C
    mov.l @r14, r3
    mov.w .L_wpool_0600FE6A, r0
    mov.l r13, @(r0, r3)
    add #0x8, r0
    mov.l @r14, r3
    mov.l @(r0, r3), r2
    mov.l r12, @r2
    bra .L_0600FE8C
    mov #-0xB, r0
.L_wpool_0600FE6A:
    .2byte 0x0360
.L_wpool_0600FE6C:
    .2byte 0x0200
.L_wpool_0600FE6E:
    .2byte 0x0364
    .balign 4
.L_DAT_060136EC_0600FE70:
    .4byte DAT_060136EC
.L_DAT_060136E8_0600FE74:
    .4byte DAT_060136E8
.L_FUN_0600C868_0600FE78:
    .4byte FUN_0600C868
.L_0600FE7C:
    mov.l @r14, r3
    mov.w .L_wpool_0600FF7A, r0
    mov.l @(4, r15), r1
    mov.l @(r0, r3), r2
    mov.l r1, @r2
.L_0600FE86:
    mov.l @r14, r0
    mov.w .L_wpool_0600FF7C, r1
    mov.l @(r0, r1), r0
.L_0600FE8C:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
