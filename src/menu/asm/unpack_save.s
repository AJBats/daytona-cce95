/* unpack_save: CCE's 0603604A-06036129
 * The same code as the backup program's unpack_save.
 * Nothing in the program leads here. */
    .global unpack_save
unpack_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x14, r9
    mov.w .L_wpool_0603609A, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_060539D4_060360A0, r3
    mov.l .L_DAT_060539D0_060360A4, r2
    mov.l r3, @r2
    mov.l .L_pool_060360A8, r4
    mov r4, r11
    mov.w .L_wpool_06036098, r8
    add r4, r8
    bra .L_06036088
    mov #0x0, r13
.L_06036070:
    mov r13, r12
    mov r11, r14
.L_06036074:
    bsr unpack_record
    mov r14, r4
    add #0xC, r14
    bsr unpack_record
    mov r14, r4
    add #0x2, r12
    cmp/ge r9, r12
    bf/s .L_06036074
    add #0xC, r14
    add r10, r11
.L_06036088:
    cmp/hs r8, r11
    bf .L_06036070
    mov.l .L_pool_060360AC, r4
    mov r4, r12
    mov.w .L_wpool_0603609C, r8
    add r4, r8
    bra .L_060360C2
    mov #0x5, r9
.L_wpool_06036098:
    .2byte 0x0E10
.L_wpool_0603609A:
    .2byte 0x00F0
.L_wpool_0603609C:
    .2byte 0x012C
    .2byte 0xFFFF
    .balign 4
.L_DAT_060539D4_060360A0:
    .4byte DAT_060539D4
.L_DAT_060539D0_060360A4:
    .4byte DAT_060539D0
.L_pool_060360A8:
    .4byte SHARED_ARCADE_RECORDS
.L_pool_060360AC:
    .4byte SHARED_ATTACK_RECORDS
.L_060360B0:
    mov r13, r11
    mov r12, r14
.L_060360B4:
    bsr unpack_record
    mov r14, r4
    add #0x1, r11
    cmp/ge r9, r11
    bf/s .L_060360B4
    add #0xC, r14
    add #0x3C, r12
.L_060360C2:
    cmp/hs r8, r12
    bf .L_060360B0
    mov.l .L_pool_060361B0, r4
    mov.w .L_wpool_060361AE, r8
    mov r4, r11
    add r4, r8
    bra .L_060360EA
    mov #0x4, r9
.L_060360D2:
    mov r13, r12
    mov r11, r14
.L_060360D6:
    bsr unpack_record
    mov r14, r4
    add #0xC, r14
    bsr unpack_record
    mov r14, r4
    add #0x2, r12
    cmp/ge r9, r12
    bf/s .L_060360D6
    add #0xC, r14
    add #0x30, r11
.L_060360EA:
    cmp/hs r8, r11
    bf .L_060360D2
    mov.l .L_pool_060361B4, r4
    mov r4, r14
    mov r4, r13
    add r10, r13
    cmp/hs r13, r14
    bt .L_0603610A
.L_060360FA:
    bsr unpack_lap_record
    mov r14, r4
    add #0x18, r14
    bsr unpack_lap_record
    mov r14, r4
    add #0x18, r14
    cmp/hs r13, r14
    bf .L_060360FA
.L_0603610A:
    bsr unpack_options
    nop
    mov.l .L_unpack_unlocks_060361B8, r2
    jsr @r2
    nop
    bsr unpack_more_times
    nop
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra unpack_last_times
    mov.l @r15+, r14
