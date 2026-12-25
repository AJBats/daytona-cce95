/* pack_more_times: CCE's 060291CE-060292ED
 * Packs the 90 longs at 002FD5C0. */
    .global pack_more_times
pack_more_times:
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov #0x0, r11
    mov.l .L_pool_060291F0, r4
    mov r4, r7
    mov.w .L_wpool_060291E2, r13
    add r4, r13
    mov.l .L_save_place_060291E8, r4
    bra .L_060292E4
    mov #0x12, r1
.L_wpool_060291E2:
    .2byte 0x0168
    .balign 4
.L_pool_060291E4:
    .4byte SHARED_GHOST_TIMES
.L_save_place_060291E8:
    .4byte save_place
.L_pool_060291EC:
    .4byte SHARED_GHOST_SECTIONS
.L_pool_060291F0:
    .4byte SHARED_LAST_SECTIONS
.L_060291F4:
    mov r11, r6
    mov r7, r5
.L_060291F8:
    mov.l @r4, r2
    mov r5, r0
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r5, r3
    add #-0x1, r2
    shlr16 r3
    shlr8 r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    shlr16 r3
    exts.w r3, r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    mov.b r3, @r2
    add #0x4, r5
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    add #-0x1, r2
    mov.l @r0, r3
    mov r5, r0
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r5, r3
    add #-0x1, r2
    shlr16 r3
    shlr8 r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    shlr16 r3
    exts.w r3, r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    mov.b r3, @r2
    add #0x4, r5
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    add #-0x1, r2
    mov.l @r0, r3
    mov r5, r0
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r5, r3
    add #-0x1, r2
    shlr16 r3
    shlr8 r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    shlr16 r3
    exts.w r3, r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    add #0x3, r6
    mov.l r2, @r4
    add #-0x1, r2
    mov.l @r0, r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    cmp/ge r1, r6
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    mov.b r3, @r2
    bf/s .L_060291F8
    add #0x4, r5
    add #0x48, r7
.L_060292E4:
    cmp/hs r13, r7
    bf .L_060291F4
    mov.l @r15+, r11
    rts
    mov.l @r15+, r13
