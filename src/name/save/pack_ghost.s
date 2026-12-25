/* pack_ghost: CCE's 0602B2EE-0602B3CB
 * Puts the 20 bytes at 002FC08C after the recording at 00210F00, and the sum of the F10Dh bytes at
 * the end. */
    .global pack_ghost
pack_ghost:
    mov #0x0, r7
    mov.l .L_ghost_data_0602B39C, r6
    mov.l .L_pool_0602B3A0, r3
    mov.l .L_save_place_0602B3C0, r4
    mov.l r3, @r6
    mov.l .L_pool_0602B3C4, r2
    mov.l .L_pool_0602B3C8, r5
    mov r5, r1
    add #0x14, r1
    cmp/hs r1, r5
    bt/s .L_0602B346
    mov.l r2, @r4
.L_0602B306:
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
    bf .L_0602B306
.L_0602B346:
    mov #0x0, r4
    mov.l .L_pool_0602B3A4, r5
.L_0602B34A:
    mov.l @r6, r3
    add r4, r3
    add #0x1, r4
    mov.b @r3, r2
    cmp/ge r5, r4
    extu.b r2, r2
    bf/s .L_0602B34A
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
    mov.l .L_pool_0602B3A8, r3
    exts.w r1, r1
    mov.l @r6, r2
    add r3, r2
    mov.b r1, @r2
    mov r7, r1
    mov.l .L_pool_0602B3AC, r2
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
    mov.l .L_pool_0602B3B0, r1
    mov.l @r6, r0
    add r1, r0
    mov.b r7, @r0
    rts
    mov #0x1, r0
    .balign 4
.L_ghost_data_0602B39C:
    .4byte ghost_data
.L_pool_0602B3A0:
    .4byte 0x00210F00
.L_pool_0602B3A4:
    .4byte 0x0000F10D
.L_pool_0602B3A8:
    .4byte 0x0000F10E
.L_pool_0602B3AC:
    .4byte 0x0000F10F
.L_pool_0602B3B0:
    .4byte 0x0000F110
.L_DAT_0603A94C_0602B3B4:
    .4byte DAT_0603A94C
.L_write_ghost_file_0602B3B8:
    .4byte write_ghost_file
.L_pool_0602B3BC:
    .4byte SHARED_SAVE_FLAGS
.L_save_place_0602B3C0:
    .4byte save_place
.L_pool_0602B3C4:
    .4byte 0x0021FF00
.L_pool_0602B3C8:
    .4byte SHARED_GHOST_TIMES
