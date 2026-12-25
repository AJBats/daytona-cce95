/* unpack_save: CCE's 0602AADA-0602ABB9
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
    mov.w .L_wpool_0602AB2A, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_0603C880_0602AB30, r3
    mov.l .L_load_place_0602AB34, r2
    mov.l r3, @r2
    mov.l .L_pool_0602AB38, r4
    mov r4, r11
    mov.w .L_wpool_0602AB28, r8
    add r4, r8
    bra .L_0602AB18
    mov #0x0, r13
.L_0602AB00:
    mov r13, r12
    mov r11, r14
.L_0602AB04:
    bsr unpack_record
    mov r14, r4
    add #0xC, r14
    bsr unpack_record
    mov r14, r4
    add #0x2, r12
    cmp/ge r9, r12
    bf/s .L_0602AB04
    add #0xC, r14
    add r10, r11
.L_0602AB18:
    cmp/hs r8, r11
    bf .L_0602AB00
    mov.l .L_pool_0602AB3C, r4
    mov r4, r12
    mov.w .L_wpool_0602AB2C, r8
    add r4, r8
    bra .L_0602AB52
    mov #0x5, r9
.L_wpool_0602AB28:
    .2byte 0x0E10
.L_wpool_0602AB2A:
    .2byte 0x00F0
.L_wpool_0602AB2C:
    .2byte 0x012C
    .2byte 0xFFFF
    .balign 4
.L_DAT_0603C880_0602AB30:
    .4byte DAT_0603C880
.L_load_place_0602AB34:
    .4byte load_place
.L_pool_0602AB38:
    .4byte SHARED_ARCADE_RECORDS
.L_pool_0602AB3C:
    .4byte SHARED_ATTACK_RECORDS
.L_0602AB40:
    mov r13, r11
    mov r12, r14
.L_0602AB44:
    bsr unpack_record
    mov r14, r4
    add #0x1, r11
    cmp/ge r9, r11
    bf/s .L_0602AB44
    add #0xC, r14
    add #0x3C, r12
.L_0602AB52:
    cmp/hs r8, r12
    bf .L_0602AB40
    mov.l .L_pool_0602AC40, r4
    mov.w .L_wpool_0602AC3E, r8
    mov r4, r11
    add r4, r8
    bra .L_0602AB7A
    mov #0x4, r9
.L_0602AB62:
    mov r13, r12
    mov r11, r14
.L_0602AB66:
    bsr unpack_record
    mov r14, r4
    add #0xC, r14
    bsr unpack_record
    mov r14, r4
    add #0x2, r12
    cmp/ge r9, r12
    bf/s .L_0602AB66
    add #0xC, r14
    add #0x30, r11
.L_0602AB7A:
    cmp/hs r8, r11
    bf .L_0602AB62
    mov.l .L_pool_0602AC44, r4
    mov r4, r14
    mov r4, r13
    add r10, r13
    cmp/hs r13, r14
    bt .L_0602AB9A
.L_0602AB8A:
    bsr unpack_lap_record
    mov r14, r4
    add #0x18, r14
    bsr unpack_lap_record
    mov r14, r4
    add #0x18, r14
    cmp/hs r13, r14
    bf .L_0602AB8A
.L_0602AB9A:
    bsr unpack_options
    nop
    mov.l .L_unpack_unlocks_0602AC48, r2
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
