/* pack_save: CCE's 060359F4-06035B49
 * Packs records, options, pads and the opened cars into the save at 060539D4 (0FBDh bytes, then a
 * checksum of 4). */
    .global pack_save
pack_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_DAT_060539CC_06035A84, r3
    mov r13, r12
    mov.l .L_pool_06035A88, r4
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r10
    mov.w .L_wpool_06035A76, r2
    mov.l r9, @-r15
    mov.l r8, @-r15
    add r2, r4
    mov.l .L_DAT_060539D4_06035A80, r9
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r9, @r3
    mov.l r4, @r15
    bra .L_06035A38
    mov #0x14, r8
.L_06035A1E:
    mov r13, r11
    mov r10, r14
.L_06035A22:
    bsr pack_record
    mov r14, r4
    add #0xC, r14
    bsr pack_record
    mov r14, r4
    add #0x2, r11
    cmp/ge r8, r11
    bf/s .L_06035A22
    add #0xC, r14
    mov.w .L_wpool_06035A78, r2
    add r2, r10
.L_06035A38:
    mov.l @r15, r3
    cmp/hs r3, r10
    bf .L_06035A1E
    mov.l .L_pool_06035A8C, r4
    mov.w .L_wpool_06035A7A, r3
    mov r4, r11
    add r3, r4
    mov.l r4, @r15
    bra .L_06035A5E
    mov #0x5, r8
.L_06035A4C:
    mov r13, r10
    mov r11, r14
.L_06035A50:
    bsr pack_record
    mov r14, r4
    add #0x1, r10
    cmp/ge r8, r10
    bf/s .L_06035A50
    add #0xC, r14
    add #0x3C, r11
.L_06035A5E:
    mov.l @r15, r3
    cmp/hs r3, r11
    bf .L_06035A4C
    mov.l .L_pool_06035A90, r4
    mov r4, r10
    mov.w .L_wpool_06035A7C, r3
    add r3, r4
    mov.l r4, @r15
    bra .L_06035AAC
    mov #0x4, r8
.L_wpool_06035A72:
    .2byte 0x0FBD
.L_wpool_06035A74:
    .2byte 0x0FBE
.L_wpool_06035A76:
    .2byte 0x0E10
.L_wpool_06035A78:
    .2byte 0x00F0
.L_wpool_06035A7A:
    .2byte 0x012C
.L_wpool_06035A7C:
    .2byte 0x01E0
    .2byte 0xFFFF
    .balign 4
.L_DAT_060539D4_06035A80:
    .4byte DAT_060539D4
.L_DAT_060539CC_06035A84:
    .4byte DAT_060539CC
.L_pool_06035A88:
    .4byte SHARED_ARCADE_RECORDS
.L_pool_06035A8C:
    .4byte SHARED_ATTACK_RECORDS
.L_pool_06035A90:
    .4byte SHARED_SECTION_RECORDS
.L_06035A94:
    mov r13, r11
    mov r10, r14
.L_06035A98:
    bsr pack_record
    mov r14, r4
    add #0xC, r14
    bsr pack_record
    mov r14, r4
    add #0x2, r11
    cmp/ge r8, r11
    bf/s .L_06035A98
    add #0xC, r14
    add #0x30, r10
.L_06035AAC:
    mov.l @r15, r2
    cmp/hs r2, r10
    bf .L_06035A94
    mov.l .L_pool_06035BD0, r4
    mov.w .L_wpool_06035BC8, r13
    mov r4, r14
    add r4, r13
    cmp/hs r13, r14
    bt .L_06035ACE
.L_06035ABE:
    bsr pack_lap_record
    mov r14, r4
    add #0x18, r14
    bsr pack_lap_record
    mov r14, r4
    add #0x18, r14
    cmp/hs r13, r14
    bf .L_06035ABE
.L_06035ACE:
    bsr pack_options
    nop
    mov.l .L_pack_unlocks_06035BD4, r3
    jsr @r3
    nop
    bsr pack_times
    nop
    bsr pack_more_times
    nop
    mov.w .L_wpool_06035BCA, r6
    mov r9, r5
    mov r9, r4
    add r6, r5
    cmp/hs r5, r4
    bt .L_06035B08
.L_06035AEC:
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
    bf/s .L_06035AEC
    add r3, r12
.L_06035B08:
    mov.w .L_wpool_06035BCC, r0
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
