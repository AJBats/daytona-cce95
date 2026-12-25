/* pack_ghost: CCE's 0603685E-0603693B
 * The same code as the backup program's pack_ghost.
 * Nothing in the program leads here. */
    .global pack_ghost
pack_ghost:
    mov #0x0, r7
    mov.l .L_DAT_060539C8_0603690C, r6
    mov.l .L_pool_06036910, r3
    mov.l .L_DAT_060539CC_06036930, r4
    mov.l r3, @r6
    mov.l .L_pool_06036934, r2
    mov.l .L_pool_06036938, r5
    mov r5, r1
    add #0x14, r1
    cmp/hs r1, r5
    bt/s .L_060368B6
    mov.l r2, @r4
.L_06036876:
    mov r5, r0
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    add #-0x1, r2
    mov.l @r5, r3
    add #0x4, r5
    shlr16 r3
    shlr8 r3
    mov.b r3, @r2
    cmp/hs r1, r5
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    add #-0x1, r2
    mov.l @r0, r3
    shlr16 r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov.l @r0, r3
    add #-0x1, r2
    shlr8 r3
    mov.b r3, @r2
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    add #-0x1, r2
    mov.l @r0, r3
    mov.b r3, @r2
    bf .L_06036876
.L_060368B6:
    mov #0x0, r4
    mov.l .L_pool_06036914, r5
.L_060368BA:
    mov.l @r6, r3
    add r4, r3
    add #0x1, r4
    mov.b @r3, r2
    cmp/ge r5, r4
    extu.b r2, r2
    bf/s .L_060368BA
    add r2, r7
    mov r7, r3
    mov.l @r6, r2
    mov r7, r1
    add r2, r5
    shlr16 r3
    shlr8 r3
    exts.b r3, r3
    mov.b r3, @r5
    shlr16 r1
    mov.l .L_pool_06036918, r3
    exts.w r1, r1
    mov.l @r6, r2
    add r3, r2
    mov.b r1, @r2
    mov r7, r1
    mov.l .L_pool_0603691C, r2
    shar r1
    mov.l @r6, r0
    shar r1
    add r2, r0
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    mov.b r1, @r0
    mov.l .L_pool_06036920, r1
    mov.l @r6, r0
    add r1, r0
    mov.b r7, @r0
    rts
    mov #0x1, r0
    .balign 4
.L_DAT_060539C8_0603690C:
    .4byte DAT_060539C8
.L_pool_06036910:
    .4byte 0x00210F00
.L_pool_06036914:
    .4byte 0x0000F10D
.L_pool_06036918:
    .4byte 0x0000F10E
.L_pool_0603691C:
    .4byte 0x0000F10F
.L_pool_06036920:
    .4byte 0x0000F110
.L_DAT_060410D8_06036924:
    .4byte DAT_060410D8
.L_write_ghost_file_06036928:
    .4byte write_ghost_file
.L_pool_0603692C:
    .4byte SHARED_SAVE_FLAGS
.L_DAT_060539CC_06036930:
    .4byte DAT_060539CC
.L_pool_06036934:
    .4byte 0x0021FF00
.L_pool_06036938:
    .4byte SHARED_GHOST_TIMES
