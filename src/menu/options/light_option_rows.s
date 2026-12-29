/* light_option_rows: CCE's 06030D10-060312CF
 * Sets the palette of each word of the options (44 entries at 0603F650): the chosen values, the
 * cursor's row. */
    .global light_option_rows
light_option_rows:
    mov.l r14, @-r15
    mov #0x0, r7
    mov.l .L_option_rows_06030E8C, r5
    mov #0x0, r4
    mov.w .L_wpool_06030E84, r6
    add r5, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x2C, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    add #-0x38, r15
.L_06030D2C:
    mov r6, r0
    add #0x2, r7
    mov.w r0, @(8, r4)
    cmp/hs r11, r7
    add #0xC, r4
    mov.w r0, @(8, r4)
    bf/s .L_06030D2C
    add #0xC, r4
    mov.w .L_wpool_06030E86, r7
    mov r7, r0
    mov.w r0, @(8, r5)
    mov.w r0, @(20, r5)
    mov #0x44, r0
    mov.w r7, @(r0, r5)
    mov #0x74, r0
    mov.w r7, @(r0, r5)
    add #0xC, r0
    mov.w r7, @(r0, r5)
    add #0x30, r0
    mov.w r7, @(r0, r5)
    add #0x30, r0
    mov.w r7, @(r0, r5)
    add #0x24, r0
    mov.w r7, @(r0, r5)
    add #0x24, r0
    mov.w r7, @(r0, r5)
    add #0xC, r0
    mov.w r7, @(r0, r5)
    add #0x60, r0
    mov.w r7, @(r0, r5)
    add #0x24, r0
    mov.w r7, @(r0, r5)
    add #0x24, r0
    mov.w r7, @(r0, r5)
    add #0xC, r0
    mov.w r7, @(r0, r5)
    add #0xC, r0
    mov.w r7, @(r0, r5)
    add #0xC, r0
    mov.w r7, @(r0, r5)
    mov.l .L_option_values_06030E90, r13
    add #0xC, r0
    mov.l .L_option_cursor_06030E94, r12
    mov #0x0, r4
    mov.w .L_wpool_06030E88, r14
    mov r13, r3
    mov.w .L_wpool_06030E8A, r6
    mov r3, r2
    mov.w r7, @(r0, r5)
    mov r3, r1
    mov.l r3, @(40, r15)
    add #0x1, r2
    mov.l r2, @(36, r15)
    add #0x2, r1
    mov.l r1, @(20, r15)
    add #0x3, r3
    mov.l r3, @(24, r15)
    mov r13, r2
    add #0x4, r2
    mov r13, r1
    mov.l r2, @(28, r15)
    mov r13, r3
    add #0x5, r1
    add #0x6, r3
    mov.l r1, @(32, r15)
    mov r13, r2
    mov.l r3, @(44, r15)
    mov r13, r1
    add #0x7, r2
    add #0x8, r1
    mov.l r2, @(52, r15)
    mov.l r1, @(48, r15)
.L_06030DBC:
    mov.l @(40, r15), r3
    mov.b @r3, r2
    extu.b r2, r2
    mov r4, r3
    add #-0x2, r3
    cmp/eq r3, r2
    bf .L_06030DDC
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r7, r0
    mov.w r0, @(8, r3)
.L_06030DDC:
    mov r4, r3
    add #-0x6, r3
    mov.l r3, @(12, r15)
    mov.l @(36, r15), r2
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r3, r1
    bf/s .L_06030E00
    mov r4, r8
    mov r4, r1
    mov r4, r2
    shll r1
    add r2, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r7, r0
    mov.w r0, @(8, r1)
.L_06030E00:
    mov.l @(20, r15), r3
    add #-0xB, r8
    mov.b @r3, r2
    extu.b r2, r2
    cmp/eq r8, r2
    bf/s .L_06030E20
    mov r4, r9
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r7, r0
    mov.w r0, @(8, r2)
.L_06030E20:
    mov.l @(24, r15), r3
    add #-0xF, r9
    mov.b @r3, r2
    extu.b r2, r2
    cmp/eq r9, r2
    bf .L_06030E3E
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r7, r0
    mov.w r0, @(8, r2)
.L_06030E3E:
    mov r4, r3
    add #-0x13, r3
    mov.l r3, @(16, r15)
    mov.l @(28, r15), r2
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r3, r1
    bf/s .L_06030E62
    mov r4, r3
    mov r4, r1
    mov r4, r2
    shll r1
    add r2, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r7, r0
    mov.w r0, @(8, r1)
.L_06030E62:
    add #-0x16, r3
    mov.l r3, @(8, r15)
    mov.l @(32, r15), r2
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r3, r1
    bf/s .L_06030E9C
    mov r4, r3
    mov r4, r1
    mov r4, r2
    shll r1
    add r2, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    bra .L_06030E98
    nop
.L_wpool_06030E84:
    .2byte 0x0080
.L_wpool_06030E86:
    .2byte 0x0090
.L_wpool_06030E88:
    .2byte 0x00A0
.L_wpool_06030E8A:
    .2byte 0x00B0
    .balign 4
.L_option_rows_06030E8C:
    .4byte option_rows
.L_option_values_06030E90:
    .4byte option_values
.L_option_cursor_06030E94:
    .4byte option_cursor
.L_06030E98:
    mov r7, r0
    mov.w r0, @(8, r1)
.L_06030E9C:
    add #-0x1A, r3
    mov.l r3, @r15
    mov.l @(44, r15), r2
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r3, r1
    bf/s .L_06030EBE
    mov r4, r10
    mov r4, r1
    mov r4, r2
    shll r1
    add r2, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r7, r0
    mov.w r0, @(8, r1)
.L_06030EBE:
    add #-0x22, r10
    mov.l @(52, r15), r3
    mov.b @r3, r2
    extu.b r2, r2
    cmp/eq r10, r2
    bf .L_06030EDC
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r7, r0
    mov.w r0, @(8, r2)
.L_06030EDC:
    mov r4, r3
    add #-0x25, r3
    mov.l r3, @(4, r15)
    mov.l @(48, r15), r2
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r3, r1
    bf .L_06030EFE
    mov r4, r1
    mov r4, r2
    shll r1
    add r2, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r7, r0
    mov.w r0, @(8, r1)
.L_06030EFE:
    mov.b @r12, r0
    add #-0xA, r0
    mov #0xD, r1
    cmp/hs r1, r0
    bf .L_06030F0C
    bra .L_060312A8
    nop
.L_06030F0C:
    shll r0
    mov r0, r1
    mova DAT_06030F18, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
    .balign 4
.L_base_06030F18:
DAT_06030F18:
    .2byte .L_06030F30 - .L_base_06030F18
    .2byte .L_06030F86 - .L_base_06030F18
    .2byte .L_06030FDA - .L_base_06030F18
    .2byte .L_06031030 - .L_base_06030F18
    .2byte .L_06031086 - .L_base_06030F18
    .2byte .L_060310DC - .L_base_06030F18
    .2byte .L_06031132 - .L_base_06030F18
    .2byte .L_06031188 - .L_base_06030F18
    .2byte .L_060311DA - .L_base_06030F18
    .2byte .L_0603122C - .L_base_06030F18
    .2byte .L_0603125E - .L_base_06030F18
    .2byte .L_060312A8 - .L_base_06030F18  /* == Ultimate: ultimate_settings ==: its words are lit below */
    .2byte .L_06031290 - .L_base_06030F18
.L_06030F30:
    tst r4, r4
    bf .L_06030F46
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06030F46:
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_06030F5E
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_06030F5E:
    mov r4, r2
    mov.b @r12, r0
    add #-0x2, r2
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r2, r3
    bt .L_06030F72
    bra .L_060312A8
    nop
.L_06030F72:
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r14, r0
    bra .L_060312A8
    mov.w r0, @(8, r2)
.L_06030F86:
    tst r4, r4
    bf .L_06030F9C
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06030F9C:
    mov r4, r0
    cmp/eq #0x5, r0
    bf .L_06030FB4
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_06030FB4:
    mov.b @r12, r0
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    mov.l @(12, r15), r2
    cmp/eq r2, r3
    bt .L_06030FC6
    bra .L_060312A8
    nop
.L_06030FC6:
    mov r4, r1
    mov r4, r3
    shll r1
    add r3, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r14, r0
    bra .L_060312A8
    mov.w r0, @(8, r1)
.L_06030FDA:
    mov r4, r0
    cmp/eq #0x9, r0
    bf .L_06030FF2
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06030FF2:
    mov r4, r0
    cmp/eq #0xA, r0
    bf .L_0603100A
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_0603100A:
    mov.b @r12, r0
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r8, r3
    bt .L_0603101A
    bra .L_060312A8
    nop
.L_0603101A:
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r14, r0
    mov.w r0, @(8, r3)
    bra .L_060312A8
    nop
.L_06031030:
    mov r4, r0
    cmp/eq #0x9, r0
    bf .L_06031048
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06031048:
    mov r4, r0
    cmp/eq #0xE, r0
    bf .L_06031060
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_06031060:
    mov.b @r12, r0
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r9, r3
    bt .L_06031070
    bra .L_060312A8
    nop
.L_06031070:
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r14, r0
    mov.w r0, @(8, r3)
    bra .L_060312A8
    nop
.L_06031086:
    mov r4, r0
    cmp/eq #0x9, r0
    bf .L_0603109E
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_0603109E:
    mov r4, r0
    cmp/eq #0x12, r0
    bf .L_060310B6
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_060310B6:
    mov.b @r12, r0
    mov.l @(16, r15), r2
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r2, r3
    bt .L_060310C8
    bra .L_060312A8
    nop
.L_060310C8:
    mov r4, r1
    mov r4, r3
    shll r1
    add r3, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r14, r0
    bra .L_060312A8
    mov.w r0, @(8, r1)
.L_060310DC:
    mov r4, r0
    cmp/eq #0x9, r0
    bf .L_060310F4
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_060310F4:
    mov r4, r0
    cmp/eq #0x15, r0
    bf .L_0603110C
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_0603110C:
    mov.b @r12, r0
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    mov.l @(8, r15), r2
    cmp/eq r2, r3
    bt .L_0603111E
    bra .L_060312A8
    nop
.L_0603111E:
    mov r4, r1
    mov r4, r3
    shll r1
    add r3, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r14, r0
    bra .L_060312A8
    mov.w r0, @(8, r1)
.L_06031132:
    mov r4, r0
    cmp/eq #0x18, r0
    bf .L_0603114A
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_0603114A:
    mov r4, r0
    cmp/eq #0x19, r0
    bf .L_06031162
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_06031162:
    mov.b @r12, r0
    mov.l @r15, r2
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r2, r3
    bt .L_06031174
    bra .L_060312A8
    nop
.L_06031174:
    mov r4, r1
    mov r4, r3
    shll r1
    add r3, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r14, r0
    bra .L_060312A8
    mov.w r0, @(8, r1)
.L_06031188:
    mov r4, r0
    cmp/eq #0x18, r0
    bf .L_060311A0
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_060311A0:
    mov r4, r0
    cmp/eq #0x21, r0
    bf .L_060311B8
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_060311B8:
    mov.b @r12, r0
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r10, r3
    bf .L_060312A8
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r14, r0
    mov.w r0, @(8, r3)
    bra .L_060312A8
    nop
.L_060311DA:
    mov r4, r0
    cmp/eq #0x18, r0
    bf .L_060311F2
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_060311F2:
    mov r4, r0
    cmp/eq #0x24, r0
    bf .L_0603120A
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_0603120A:
    mov.b @r12, r0
    mov.l @(4, r15), r2
    add #-0xA, r0
    mov.b @(r0, r13), r3
    extu.b r3, r3
    cmp/eq r2, r3
    bf .L_060312A8
    mov r4, r1
    mov r4, r3
    shll r1
    add r3, r1
    shll2 r1
    exts.w r1, r1
    add r5, r1
    mov r14, r0
    bra .L_060312A8
    mov.w r0, @(8, r1)
.L_0603122C:
    mov r4, r0
    cmp/eq #0x28, r0
    bf .L_06031244
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06031244:
    mov r4, r0
    cmp/eq #0x27, r0
    bf .L_060312A8
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    bra .L_060312A8
    mov.w r0, @(8, r2)
.L_0603125E:
    mov r4, r0
    cmp/eq #0x2A, r0
    bf .L_06031276
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06031276:
    mov r4, r0
    cmp/eq #0x29, r0
    bf .L_060312A8
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r5, r2
    mov r6, r0
    bra .L_060312A8
    mov.w r0, @(8, r2)
.L_06031290:
    mov r4, r0
    cmp/eq #0x2B, r0
    bf .L_060312A8
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r5, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_060312A8:
    add #0x1, r4
    cmp/hs r11, r4
    bt .L_060312B2
    bra .L_06030DBC
    nop
.L_060312B2:
    /* == Ultimate: arcade_skill == */
    /* DIFFICULTY's fourth value, ARCADE, isn't behind the other three but at the table's end, so CCE's code has just
     * lit the word that is there, the next row's name. */
    mov #0x40, r1
    mov.b @(3, r13), r0
    cmp/eq #3, r0
    bf/s .L_arcade_skill_light
    shll r1  /* not chosen */
    mov r7, r1
    mov.b @r12, r0
    cmp/eq #0xD, r0
    bf .L_arcade_skill_light
    mov #0x70, r0
    shll r0
    mov.w r7, @(r0, r5)
    mov r14, r1
.L_arcade_skill_light:
    mov #0x43, r0
    shll2 r0
    shll r0
    mov.w r1, @(r0, r5)
    add #0xC, r0
    mov.w r1, @(r0, r5)
    /* == Ultimate: ultimate_settings == */
    /* ULTIMATE SETTINGS and its prompt, the table's last two entries. */
    mov r7, r1
    mov.b @r12, r0
    cmp/eq #0x15, r0
    bf .L_ultimate_settings_light
    mov r6, r1
.L_ultimate_settings_light:
    mov #0x46, r0
    shll2 r0
    shll r0
    mov.w r1, @(r0, r5)
    add #0xC, r0
    mov.w r1, @(r0, r5)
    /* CCE's again */
    add #0x38, r15
    mov.l .L_pool_060312CC, r3
    mov.l .L_draw_option_rows_060312C8, r4
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
    .balign 4
.L_draw_option_rows_060312C8:
    .4byte draw_option_rows
.L_pool_060312CC:
    .4byte main_add_vblank_routine
