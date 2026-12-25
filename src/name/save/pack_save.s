/* pack_save: CCE's 0602A484-0602A5D9
 * Packs records, options, pads and the opened cars into the save at 060539D4 (0FBDh bytes, then a
 * checksum of 4). */
    .global pack_save
pack_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_save_place_0602A514, r3
    mov r13, r12
    mov.l .L_pool_0602A518, r4
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r10
    mov.w .L_wpool_0602A506, r2
    mov.l r9, @-r15
    mov.l r8, @-r15
    add r2, r4
    mov.l .L_DAT_0603C880_0602A510, r9
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r9, @r3
    mov.l r4, @r15
    bra .L_0602A4C8
    mov #0x14, r8
.L_0602A4AE:
    mov r13, r11
    mov r10, r14
.L_0602A4B2:
    bsr pack_record
    mov r14, r4
    add #0xC, r14
    bsr pack_record
    mov r14, r4
    add #0x2, r11
    cmp/ge r8, r11
    bf/s .L_0602A4B2
    add #0xC, r14
    mov.w .L_wpool_0602A508, r2
    add r2, r10
.L_0602A4C8:
    mov.l @r15, r3
    cmp/hs r3, r10
    bf .L_0602A4AE
    mov.l .L_pool_0602A51C, r4
    mov.w .L_wpool_0602A50A, r3
    mov r4, r11
    add r3, r4
    mov.l r4, @r15
    bra .L_0602A4EE
    mov #0x5, r8
.L_0602A4DC:
    mov r13, r10
    mov r11, r14
.L_0602A4E0:
    bsr pack_record
    mov r14, r4
    add #0x1, r10
    cmp/ge r8, r10
    bf/s .L_0602A4E0
    add #0xC, r14
    add #0x3C, r11
.L_0602A4EE:
    mov.l @r15, r3
    cmp/hs r3, r11
    bf .L_0602A4DC
    mov.l .L_pool_0602A520, r4
    mov r4, r10
    mov.w .L_wpool_0602A50C, r3
    add r3, r4
    mov.l r4, @r15
    bra .L_0602A53C
    mov #0x4, r8
.L_wpool_0602A502:
    .2byte 0x0FBD
.L_wpool_0602A504:
    .2byte 0x0FBE
.L_wpool_0602A506:
    .2byte 0x0E10
.L_wpool_0602A508:
    .2byte 0x00F0
.L_wpool_0602A50A:
    .2byte 0x012C
.L_wpool_0602A50C:
    .2byte 0x01E0
    .2byte 0xFFFF
    .balign 4
.L_DAT_0603C880_0602A510:
    .4byte DAT_0603C880
.L_save_place_0602A514:
    .4byte save_place
.L_pool_0602A518:
    .4byte SHARED_ARCADE_RECORDS
.L_pool_0602A51C:
    .4byte SHARED_ATTACK_RECORDS
.L_pool_0602A520:
    .4byte SHARED_SECTION_RECORDS
.L_0602A524:
    mov r13, r11
    mov r10, r14
.L_0602A528:
    bsr pack_record
    mov r14, r4
    add #0xC, r14
    bsr pack_record
    mov r14, r4
    add #0x2, r11
    cmp/ge r8, r11
    bf/s .L_0602A528
    add #0xC, r14
    add #0x30, r10
.L_0602A53C:
    mov.l @r15, r2
    cmp/hs r2, r10
    bf .L_0602A524
    mov.l .L_pool_0602A660, r4
    mov.w .L_wpool_0602A658, r13
    mov r4, r14
    add r4, r13
    cmp/hs r13, r14
    bt .L_0602A55E
.L_0602A54E:
    bsr pack_lap_record
    mov r14, r4
    add #0x18, r14
    bsr pack_lap_record
    mov r14, r4
    add #0x18, r14
    cmp/hs r13, r14
    bf .L_0602A54E
.L_0602A55E:
    bsr pack_options
    nop
    mov.l .L_pack_unlocks_0602A664, r3
    jsr @r3
    nop
    bsr pack_times
    nop
    bsr pack_more_times
    nop
    mov.w .L_wpool_0602A65A, r6
    mov r9, r5
    mov r9, r4
    add r6, r5
    cmp/hs r5, r4
    bt .L_0602A598
.L_0602A57C:
    mov.b @r4, r3
    add #0x1, r4
    mov.b @r4, r2
    extu.b r3, r3
    add r3, r12
    extu.b r2, r2
    add r2, r12
    add #0x1, r4
    mov.b @r4, r3
    add #0x1, r4
    extu.b r3, r3
    cmp/hs r5, r4
    bf/s .L_0602A57C
    add r3, r12
.L_0602A598:
    mov.w .L_wpool_0602A65C, r0
    mov r12, r2
    add r9, r6
    mov r12, r3
    shlr16 r3
    shlr8 r3
    mov.b r3, @r6
    shlr16 r2
    exts.w r2, r2
    mov r12, r3
    mov.b r2, @(r0, r9)
    shar r3
    add #0x1, r0
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    mov.b r3, @(r0, r9)
    add #0x1, r0
    mov.b r12, @(r0, r9)
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
