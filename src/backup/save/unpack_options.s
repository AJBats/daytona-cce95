/* unpack_options: CCE's 0602952C-060296B3
 * Unpacks the settings (002FC398-002FC3A6) from their bits. */
    .global unpack_options
unpack_options:
    mov.l .L_pool_0602968C, r5
    mov.l .L_load_place_06029688, r4
    mov.l .L_pool_06029690, r3
    mov.l @r4, r0
    mov.l .L_pool_06029694, r2
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and #0x3, r0
    mov.b r0, @r5
    mov.l @r4, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x3, r0
    mov.b r0, @(1, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    and #0x3, r0
    mov.b r0, @r3
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x3, r0
    mov.b r0, @r2
    mov.l @r4, r3
    add #0x1, r3
    mov r3, r0
    mov.l r3, @r4
    mov.l .L_pool_06029698, r5
    /* == Ultimate: attract_save_bkup == */
    mov.b @r0, r1  /* the byte; r5: 002FC39B */
    mov.l .L_pool_060296A0, r3
    mov r1, r0
    and #0x7, r0
    mov.b r0, @r3  /* ghost type */
    mov r1, r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @(12, r3)  /* the attract (002FC3AB) */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    and #0x1, r0
    mov.b r0, @(3, r5)  /* time attack section lap */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @(2, r5)  /* time attack time compare */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    and #0x1, r0
    mov.b r0, @(1, r5)  /* arcade section lap */
    mov r1, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @r5  /* arcade time compare */
    mov.l .L_pool_060296AC, r5  /* the next byte's */
    nop
    nop
    nop
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov r2, r0
    mov.l .L_pool_060296A8, r3
    mov.b @r0, r0
    mov.l .L_pool_060296A4, r2
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    shlr2 r0
    shlr r0
    and #0x1, r0
    mov.b r0, @r2
    mov.l @r4, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @r3
    mov.l @r4, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @r5
    mov.l @r4, r2
    add #0x1, r2
    mov r2, r0
    mov.l r2, @r4
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.b r0, @(1, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @(2, r5)
    mov.l @r4, r2
    add #0x1, r2
    mov r2, r0
    mov.l r2, @r4
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.b r0, @(3, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0xF, r0
    mov.b r0, @(4, r5)
    mov.l @r4, r2
    add #0x1, r2
    mov r2, r0
    mov.l r2, @r4
    mov.l .L_pool_060296B0, r5
    mov.b @r0, r0
    mov r5, r6
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @r5
    add #0x3, r6
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x7, r0
    mov.b r0, @r6
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov r2, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @(1, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x7, r0
    mov.b r0, @(1, r6)
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    mov r2, r0
    mov.b @r0, r0
    extu.b r0, r0
    shlr2 r0
    shlr2 r0
    and #0x7, r0
    mov.b r0, @(2, r5)
    mov.l @r4, r0
    mov.b @r0, r0
    and #0x7, r0
    mov.b r0, @(2, r6)
    mov.l @r4, r2
    add #0x1, r2
    rts
    mov.l r2, @r4
    .balign 4
.L_load_place_06029688:
    .4byte load_place
.L_pool_0602968C:
    .4byte SHARED_HANDLING_1
.L_pool_06029690:
    .4byte SHARED_ARCADE_TYPE
.L_pool_06029694:
    .4byte SHARED_SKILL
.L_pool_06029698:
    .4byte SHARED_DIFFERENCES
    .balign 4
    /* == Ultimate: attract_save_bkup == */
.L_pool_060296A0:
    .4byte SHARED_GHOST_CAR
.L_pool_060296A4:
    .4byte SHARED_SOUND_OUTPUT
.L_pool_060296A8:
    .4byte SHARED_MUSIC_VOLUME
    /* == Ultimate: attract_save_bkup == */
.L_pool_060296AC:
    .4byte SHARED_SONGS
.L_pool_060296B0:
    .4byte SHARED_LAYOUTS_BY_PAD
