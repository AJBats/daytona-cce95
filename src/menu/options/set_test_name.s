/* set_test_name: CCE's 06032162-060321D7
 * Points the sound page's test row at the name of entry sound_test; entries from 23h on are sounds
 * and use other letters. */
    .global set_test_name
set_test_name:
    mov #0x23, r2
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_sound_test_entry_060321F8, r14
    mov.l .L_sound_test_letters_060321FC, r13
    mov.b @r14, r14
    extu.b r14, r3
    cmp/ge r2, r3
    bt/s .L_06032190
    mov.b @r13, r4
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_0603218A
    mov.l .L_pool_06032200, r3
    mov.l .L_pool_06032204, r5
    mov.l .L_pool_06032208, r4
    mov.l .L_copy_bytes_0603220C, r1
    jsr @r1
    mov.l @r3, r6
.L_0603218A:
    mov #0x0, r3
    bra .L_060321A4
    mov.b r3, @r13
.L_06032190:
    tst r4, r4
    bf .L_060321A0
    mov.l .L_pool_06032210, r1
    mov.l .L_pool_06032204, r5
    mov.l .L_pool_06032214, r4
    mov.l .L_copy_bytes_0603220C, r3
    jsr @r3
    mov.l @r1, r6
.L_060321A0:
    mov #0x1, r2
    mov.b r2, @r13
.L_060321A4:
    mov.l .L_sound_test_row_06032218, r5
    extu.b r14, r4
    mov.l .L_sound_test_names_0603221C, r3
    mov #0x8, r6
    shll2 r4
    shll r4
    add r3, r4
    mov.l @r4, r2
    mov.l r2, @r5
    mov.w @(4, r4), r0
    mov.l .L_pool_06032220, r2
    extu.w r0, r1
    jsr @r2
    mov r6, r0
    mov.b r0, @(10, r5)
    mov.w @(6, r4), r0
    mov.l .L_pool_06032220, r2
    extu.b r0, r1
    jsr @r2
    mov r6, r0
    mov.l .L_sound_test_name_x_06032224, r1
    mov.b r0, @r1
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
