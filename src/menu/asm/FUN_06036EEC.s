/* FUN_06036EEC: CCE's 06036EEC-06036F6F
 * Nothing in the program leads here. */
    .global FUN_06036EEC
FUN_06036EEC:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_06056B8C_06036F20, r13
    mov.l .L_DAT_06056A20_06036F1C, r12
    mov.l .L_DAT_060539C0_06036F24, r8
    mov.l .L_backup_select_partition_06036F10, r9
    mov.w .L_wpool_06036F0C, r10
    bra .L_06036F52
    mov #0x0, r11
.L_wpool_06036F0A:
    .2byte 0x0FC1
.L_wpool_06036F0C:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_backup_select_partition_06036F10:
    .4byte backup_select_partition
.L_DAT_06056A24_06036F14:
    .4byte DAT_06056A24
.L_backup_status_06036F18:
    .4byte backup_status
.L_DAT_06056A20_06036F1C:
    .4byte DAT_06056A20
.L_DAT_06056B8C_06036F20:
    .4byte DAT_06056B8C
.L_DAT_060539C0_06036F24:
    .4byte DAT_060539C0
.L_FUN_06057BD0_06036F28:
    .4byte FUN_06057BD0
.L_DAT_06056B88_06036F2C:
    .4byte DAT_06056B88
.L_06036F30:
    mov.w @(2, r12), r0
    mov r12, r14
    mov.w @r14, r4
    mov r0, r5
    jsr @r9
    extu.w r4, r4
    mov.l @r8, r5
    mov r13, r7
    mov.w @r14, r4
    mov #0x4, r6
    mov.l .L_FUN_06057BD0_06036FDC, r3
    jsr @r3
    extu.w r4, r4
    add #0x1, r11
    mov.l r0, @(32, r14)
    add r10, r13
    add #0x24, r12
.L_06036F52:
    extu.w r11, r2
    mov.l .L_DAT_06056B88_06036FE0, r1
    mov.w @r1, r3
    extu.w r3, r3
    cmp/ge r3, r2
    bf .L_06036F30
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
