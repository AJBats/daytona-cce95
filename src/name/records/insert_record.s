/* insert_record: CCE's 0602BE78-0602BFA1
 * Puts the new record in the list of 20 (arcade) or five (time attack), the slower ones one place
 * down. Bit 31 of the result is set if the race's best lap is better than the stored one. */
    .global insert_record
insert_record:
    mov.l r14, @-r15
    mov #0x14, r4
    mov.l .L_pool_0602BEC4, r2
    mov r4, r6
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_0602BE98
    mov r12, r14
    bra .L_0602BE9A
    mov r4, r5
.L_0602BE98:
    mov #0x5, r5
.L_0602BE9A:
    mov r5, r2
    mov.l .L_pool_0602BEC8, r8
    mov.l .L_pool_0602BEDC, r9
    mov.w .L_wpool_0602BEC2, r7
    mov r8, r0
    mov.l @(8, r9), r11
    add r7, r2
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r0, r2
    mov.l @(8, r2), r1
    cmp/hi r11, r1
    bf .L_0602BF52
    mov #0x0, r4
    mov r5, r10
    bra .L_0602BF4E
    add #-0x1, r10
.L_wpool_0602BEC2:
    .2byte 0x00FF
    .balign 4
.L_pool_0602BEC4:
    .4byte SHARED_MODE
.L_pool_0602BEC8:
    .4byte SHARED_TOP_RECORDS
.L_pool_0602BECC:
    .4byte SHARED_NEW_RECORD + 0x8
.L_pool_0602BED0:
    .4byte SHARED_TOP_LAP
.L_pool_0602BED4:
    .4byte SHARED_NEW_LAP
.L_pool_0602BED8:
    .4byte 0x80000000
.L_pool_0602BEDC:
    .4byte SHARED_NEW_RECORD
.L_0602BEE0:
    mov r4, r3
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    extu.b r3, r3
    add r0, r3
    mov.l @(8, r3), r1
    cmp/hi r11, r1
    bf .L_0602BF4C
    mov r10, r5
    mov r10, r6
    add r7, r6
    mov r6, r3
    shll r6
    add r3, r6
    shll2 r6
    extu.b r6, r6
    add r0, r6
    mov r10, r7
    mov r10, r3
    shll r7
    add r3, r7
    shll2 r7
    extu.b r7, r7
    cmp/hi r4, r5
    bf/s .L_0602BF2E
    add r0, r7
.L_0602BF18:
    mov.l @r6, r3
    add #-0x1, r5
    mov.l r3, @r7
    cmp/hi r4, r5
    mov.l @(4, r6), r3
    mov.l r3, @(4, r7)
    mov.l @(8, r6), r3
    add #-0xC, r6
    mov.l r3, @(8, r7)
    bt/s .L_0602BF18
    add #-0xC, r7
.L_0602BF2E:
    mov r4, r3
    mov.l @r9, r1
    mov r4, r2
    shll r3
    add r2, r3
    shll2 r3
    extu.b r3, r3
    add r8, r3
    mov.l r1, @r3
    mov.l @(4, r9), r1
    mov.l r1, @(4, r3)
    mov.l @(8, r9), r1
    mov.l r1, @(8, r3)
    bra .L_0602BF52
    mov r4, r6
.L_0602BF4C:
    add #0x1, r4
.L_0602BF4E:
    cmp/hs r5, r4
    bf .L_0602BEE0
.L_0602BF52:
    mov #0x0, r4
    mov.l .L_pool_0602C088, r9
    mov #0x10, r11
    mov.l .L_pool_0602C08C, r10
.L_0602BF5A:
    mov r10, r7
    add #0x8, r7
    mov r4, r5
    mov r4, r0
    add #0x4, r4
    mov.l @(r0, r7), r3
    mov r9, r0
    add r3, r12
    add #0x8, r0
    mov.l @(r0, r5), r2
    add r4, r7
    mov.l @r7, r3
    add r2, r14
    mov r4, r5
    add r3, r12
    add r5, r0
    add #0x4, r4
    mov.l @r0, r2
    cmp/hs r11, r4
    bf/s .L_0602BF5A
    add r2, r14
    cmp/hi r14, r12
    bf .L_0602BF92
    mov #0x0, r3
    cmp/hi r3, r14
    bf .L_0602BF92
    mov.l .L_pool_0602C090, r1
    or r1, r6
.L_0602BF92:
    mov r6, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
