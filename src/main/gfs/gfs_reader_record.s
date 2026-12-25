/* gfs_reader_record: CCE's 0600CF9E-0600D2CD
 * Takes a whole folder record: place, size, flags, name. */
    .global gfs_reader_record
gfs_reader_record:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    mov r5, r12
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l @r14, r0
    tst r0, r0
    bf/s .L_0600CFC4
    mov #0x0, r9
    mov r9, r0
    mov.b r0, @(8, r12)
    bra .L_0600D2BA
    mov #0x0, r0
.L_0600CFC4:
    mov r15, r5
    bsr gfs_reader_length
    mov r14, r4
    mov.b r0, @(8, r12)
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600CFD8
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600CFD8:
    mov.b @(8, r12), r0
    tst r0, r0
    bf .L_0600CFE2
    bra .L_0600D2BA
    mov #0x0, r0
.L_0600CFE2:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600CFF4
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600CFF4:
    mov r15, r5
    bsr gfs_reader_long_both
    mov r14, r4
    mov.w .L_wpool_0600D038, r2
    add r2, r0
    mov.l r0, @r12
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600D00C
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D00C:
    mov r15, r5
    bsr gfs_reader_long_both
    mov r14, r4
    mov.l r0, @(4, r12)
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600D020
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D020:
    mov r9, r13
    mov #0x7, r11
.L_0600D024:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D040
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_wpool_0600D036:
    .2byte 0x0800
.L_wpool_0600D038:
    .2byte 0x0096
    .2byte 0xFFFF
    .balign 4
.L_gfs_read_0600D03C:
    .4byte gfs_read
.L_0600D040:
    add #0x1, r13
    cmp/ge r11, r13
    bf .L_0600D024
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.b r0, @(8, r15)
    mov.l @r15, r2
    tst r2, r2
    bt .L_0600D05A
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D05A:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.b r0, @(10, r12)
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600D06E
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D06E:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.b r0, @(11, r12)
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600D082
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D082:
    mov r15, r5
    bsr gfs_reader_word_both
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D094
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D094:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov r0, r4
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600D0A8
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D0A8:
    extu.b r4, r11
    mov r11, r3
    add #0x21, r3
    mov r12, r10
    mov.l r3, @(4, r15)
    mov r9, r13
    add #0xC, r10
    bra .L_0600D0E4
    mov #0x8, r8
.L_0600D0BA:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov r0, r4
    mov.l @r15, r0
    tst r0, r0
    bt/s .L_0600D0D0
    add #0x1, r13
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D0D0:
    exts.b r4, r0
    cmp/eq #0x3B, r0
    bt .L_0600D0F2
    exts.b r4, r0
    mov.b r4, @r10
    cmp/eq #0x2E, r0
    bf/s .L_0600D0E4
    add #0x1, r10
    bra .L_0600D0F2
    mov r10, r8
.L_0600D0E4:
    cmp/gt r8, r11
    bf .L_0600D0EC
    bra .L_0600D0EE
    mov r8, r3
.L_0600D0EC:
    mov r11, r3
.L_0600D0EE:
    cmp/ge r3, r13
    bf .L_0600D0BA
.L_0600D0F2:
    exts.b r4, r0
    cmp/eq #0x3B, r0
    bf .L_0600D118
    cmp/ge r11, r13
    bt .L_0600D1A6
.L_0600D0FC:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt/s .L_0600D110
    add #0x1, r13
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D110:
    cmp/ge r11, r13
    bf .L_0600D0FC
    bra .L_0600D1A6
    nop
.L_0600D118:
    exts.b r4, r0
    cmp/eq #0x2E, r0
    bt .L_0600D1A6
    cmp/ge r11, r13
    bt .L_0600D1A6
.L_0600D122:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov r0, r4
    mov.l @r15, r0
    tst r0, r0
    bt/s .L_0600D138
    add #0x1, r13
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D138:
    exts.b r4, r0
    cmp/eq #0x2E, r0
    bf .L_0600D146
    mov.b r4, @r10
    add #0x1, r10
    bra .L_0600D1A6
    mov r10, r8
.L_0600D146:
    cmp/ge r11, r13
    bf .L_0600D122
    bra .L_0600D1A6
    nop
.L_0600D14E:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov r0, r4
    mov.l @r15, r0
    tst r0, r0
    bt/s .L_0600D164
    add #0x1, r13
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D164:
    exts.b r4, r0
    cmp/eq #0x3B, r0
    bf .L_0600D18A
    cmp/ge r11, r13
    bt .L_0600D1AA
.L_0600D16E:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt/s .L_0600D182
    add #0x1, r13
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D182:
    cmp/ge r11, r13
    bf .L_0600D16E
    bra .L_0600D1AA
    nop
.L_0600D18A:
    mov r10, r3
    sub r8, r3
    mov #0x3, r2
    cmp/gt r2, r3
    bt .L_0600D1A6
    mov r12, r3
    add #0xC, r3
    mov r10, r1
    sub r3, r1
    mov #0xC, r2
    cmp/ge r2, r1
    bt .L_0600D1A6
    mov.b r4, @r10
    add #0x1, r10
.L_0600D1A6:
    cmp/ge r11, r13
    bf .L_0600D14E
.L_0600D1AA:
    mov r12, r3
    add #0xC, r3
    mov r10, r2
    sub r3, r2
    mov #0xC, r1
    cmp/ge r1, r2
    bt/s .L_0600D1BC
    mov r11, r0
    mov.b r9, @r10
.L_0600D1BC:
    add #0x1, r0
    tst #0x1, r0
    bt .L_0600D1DA
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D1D4
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D1D4:
    mov.l @(4, r15), r3
    add #0x1, r3
    mov.l r3, @(4, r15)
.L_0600D1DA:
    mov.b @(12, r12), r0
    tst r0, r0
    bf .L_0600D1EE
    mov.l .L_this_directory_text_0600D2A4, r1
    mov r12, r0
    mov.l .L_copy_text_0600D2A8, r3
    jsr @r3
    add #0xC, r0
    bra .L_0600D1FE
    nop
.L_0600D1EE:
    mov.b @(12, r12), r0
    cmp/eq #0x1, r0
    bf .L_0600D1FE
    mov.l .L_parent_directory_text_0600D2AC, r1
    mov r12, r0
    mov.l .L_copy_text_0600D2A8, r2
    jsr @r2
    add #0xC, r0
.L_0600D1FE:
    mov.b @(8, r12), r0
    mov.l @(4, r15), r3
    extu.b r0, r0
    cmp/ge r0, r3
    bt .L_0600D292
    mov r15, r5
    bsr gfs_reader_long
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D21A
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D21A:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    and #0xF8, r0
    mov.b r0, @(9, r12)
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600D230
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D230:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D242
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D242:
    mov r15, r5
    bsr gfs_reader_word
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D254
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D254:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov #0x19, r1
    add r12, r1
    mov.b r0, @r1
    mov.l @r15, r2
    tst r2, r2
    bt .L_0600D26C
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D26C:
    mov.l @(4, r15), r13
    bra .L_0600D286
    add #0x9, r13
.L_0600D272:
    mov r15, r5
    bsr gfs_reader_byte
    mov r14, r4
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600D284
    mov.l @r15, r0
    bra .L_0600D2BA
    nop
.L_0600D284:
    add #0x1, r13
.L_0600D286:
    mov.b @(8, r12), r0
    extu.b r0, r0
    cmp/ge r0, r13
    bf .L_0600D272
    bra .L_0600D2B8
    nop
.L_0600D292:
    mov.b @(8, r15), r0
    extu.b r0, r0
    tst #0x2, r0
    bt .L_0600D2B0
    mov.w .L_wpool_0600D2A0, r0
    bra .L_0600D2B2
    nop
.L_wpool_0600D2A0:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_this_directory_text_0600D2A4:
    .4byte this_directory_text
.L_copy_text_0600D2A8:
    .4byte copy_text
.L_parent_directory_text_0600D2AC:
    .4byte parent_directory_text
.L_0600D2B0:
    mov #0x0, r0
.L_0600D2B2:
    mov.b r0, @(9, r12)
    mov #0x19, r0
    mov.b r9, @(r0, r12)
.L_0600D2B8:
    mov #0x0, r0
.L_0600D2BA:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
