/* unpack_save: CCE's 060292EE-060293CD
 * Unpacks the records file from save_buffer to where the game keeps records, best laps, settings
 * and opened cars, as pack_save packed it. */
    .global unpack_save
unpack_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x14, r9
    mov.w .L_wpool_0602933E, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_save_buffer_06029344, r3
    mov.l .L_load_place_06029348, r2
    mov.l r3, @r2
    mov.l .L_pool_0602934C, r4
    mov r4, r11
    mov.w .L_wpool_0602933C, r8
    add r4, r8
    bra .L_0602932C
    mov #0x0, r13
.L_06029314:
    mov r13, r12
    mov r11, r14
.L_06029318:
    bsr unpack_record
    mov r14, r4
    add #0xC, r14
    bsr unpack_record
    mov r14, r4
    add #0x2, r12
    cmp/ge r9, r12
    bf/s .L_06029318
    add #0xC, r14
    add r10, r11
.L_0602932C:
    cmp/hs r8, r11
    bf .L_06029314
    mov.l .L_pool_06029350, r4
    mov r4, r12
    mov.w .L_wpool_06029340, r8
    add r4, r8
    bra .L_06029366
    mov #0x5, r9
.L_wpool_0602933C:
    .2byte 0x0E10
.L_wpool_0602933E:
    .2byte 0x00F0
.L_wpool_06029340:
    .2byte 0x012C
    .2byte 0xFFFF
    .balign 4
.L_save_buffer_06029344:
    .4byte save_buffer
.L_load_place_06029348:
    .4byte load_place
.L_pool_0602934C:
    .4byte SHARED_ARCADE_RECORDS
.L_pool_06029350:
    .4byte SHARED_ATTACK_RECORDS
.L_06029354:
    mov r13, r11
    mov r12, r14
.L_06029358:
    bsr unpack_record
    mov r14, r4
    add #0x1, r11
    cmp/ge r9, r11
    bf/s .L_06029358
    add #0xC, r14
    add #0x3C, r12
.L_06029366:
    cmp/hs r8, r12
    bf .L_06029354
    mov.l .L_pool_06029454, r4
    mov.w .L_wpool_06029452, r8
    mov r4, r11
    add r4, r8
    bra .L_0602938E
    mov #0x4, r9
.L_06029376:
    mov r13, r12
    mov r11, r14
.L_0602937A:
    bsr unpack_record
    mov r14, r4
    add #0xC, r14
    bsr unpack_record
    mov r14, r4
    add #0x2, r12
    cmp/ge r9, r12
    bf/s .L_0602937A
    add #0xC, r14
    add #0x30, r11
.L_0602938E:
    cmp/hs r8, r11
    bf .L_06029376
    mov.l .L_pool_06029458, r4
    mov r4, r14
    mov r4, r13
    add r10, r13
    cmp/hs r13, r14
    bt .L_060293AE
.L_0602939E:
    bsr unpack_lap_record
    mov r14, r4
    add #0x18, r14
    bsr unpack_lap_record
    mov r14, r4
    add #0x18, r14
    cmp/hs r13, r14
    bf .L_0602939E
.L_060293AE:
    bsr unpack_options
    nop
    mov.l .L_unpack_unlocks_0602945C, r2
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
