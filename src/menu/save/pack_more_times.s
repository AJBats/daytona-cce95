/* pack_more_times: CCE's 06035F2A-06036049
 * Packs the 90 longs at 002FD5C0. */
    .global pack_more_times
pack_more_times:
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov #0x0, r11
    mov.l .L_pool_06035F4C, r4
    mov r4, r7
    mov.w .L_wpool_06035F3E, r13
    add r4, r13
    mov.l .L_DAT_060539CC_06035F44, r4
    bra .L_06036040
    mov #0x12, r1
.L_wpool_06035F3E:
    .2byte 0x0168
    .balign 4
.L_pool_06035F40:
    .4byte SHARED_GHOST_TIMES
.L_DAT_060539CC_06035F44:
    .4byte DAT_060539CC
.L_pool_06035F48:
    .4byte SHARED_GHOST_SECTIONS
.L_pool_06035F4C:
    .4byte SHARED_LAST_SECTIONS
.L_06035F50:
    mov r11, r6
    mov r7, r5
.L_06035F54:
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
    bf/s .L_06035F54
    add #0x4, r5
    add #0x48, r7
.L_06036040:
    cmp/hs r13, r7
    bf .L_06035F50
    mov.l @r15+, r11
    rts
    mov.l @r15+, r13
