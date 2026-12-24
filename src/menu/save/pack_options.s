/* pack_options: CCE's 06035CD0-06035DFF
 * Packs the options, songs and button layouts. */

/* Ultimate, attract_save_slct:
 * Options > Sound > ATTRACT kept in the backup: SLCT.BIN's copy of the settings pack and unpack.
 * BKUP.BIN, NAME.BIN and SLCT.BIN each carry the same two routines; patches/attract_save_bkup.s,
 * _name.s and _slct.s are the same but for where they sit.
 *
 * The settings go to the backup packed into bytes. The second holds the
 * time compare and section lap bits (002FC39B-002FC39E) in bits 7-4 and the
 * ghost type (002FC39F, 0-6) in bits 3-0; unpacking keeps the ghost's
 * bits 2-0. The attract's choice (002FC3AB, src/main/load/load_attract_half.s) now
 * rides in bit 3, so a backup from before it reads as ORIGINAL (0). Both
 * byte sequences are rewritten shorter, bit by bit, to make the room.
 */

    .global pack_options
pack_options:
    mov.l .L_pool_06035DD8, r5
    mov.l .L_DAT_060539CC_06035DD4, r4
    mov.l .L_pool_06035DDC, r1
    mov.l @r4, r3
    mov.l .L_pool_06035DE4, r6
    add #0x1, r3
    mov.l r3, @r4
    add #-0x1, r3
    mov.b @r5, r2
    shll2 r2
    mov.b @(1, r5), r0
    shll2 r2
    mov.l .L_pool_06035DE8, r5
    shll2 r0
    shll2 r2
    shll2 r0
    or r0, r2
    mov.b @r1, r0
    mov.l .L_pool_06035DE0, r1
    shll2 r0
    or r0, r2
    mov.b @r1, r0
    or r0, r2
    mov.b r2, @r3
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    add #-0x1, r3
    /* == Ultimate: attract_save_slct == */
    mov.b @r6, r2  /* arcade time compare (002FC39B) */
    shll r2
    mov.b @(1, r6), r0  /* section lap */
    or r0, r2
    shll r2
    mov.b @r5, r0  /* time attack time compare (002FC39D) */
    or r0, r2
    shll r2
    mov.b @(1, r5), r0  /* section lap */
    or r0, r2
    shll r2
    mov.l .L_pool_06035DEC, r1
    mov.b @(12, r1), r0  /* the attract (002FC3AB) */
    or r0, r2
    shll2 r2
    shll r2
    mov.b @r1, r0  /* ghost type */
    or r0, r2
    mov.l .L_pool_06035DF0, r5  /* the next byte's */
    mov.b r2, @r3
    nop
    nop
    nop
    nop
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    add #-0x1, r3
    mov.l .L_pool_06035DF4, r0
    mov.b @r0, r2
    mov.l .L_pool_06035DF8, r0
    shll2 r2
    shll2 r2
    shll2 r2
    shll r2
    mov.b @r0, r1
    shll2 r1
    shll2 r1
    or r1, r2
    mov.b @r5, r1
    or r1, r2
    mov.b r2, @r3
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    add #-0x1, r3
    mov.b @(1, r5), r0
    shll2 r0
    shll2 r0
    mov r0, r2
    mov.b @(2, r5), r0
    or r2, r0
    mov.b r0, @r3
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    mov.b @(3, r5), r0
    add #-0x1, r3
    shll2 r0
    shll2 r0
    mov r0, r2
    mov.b @(4, r5), r0
    or r2, r0
    mov.b r0, @r3
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    add #-0x1, r3
    mov.l .L_pool_06035DFC, r7
    mov r7, r5
    mov.b @r5, r2
    mov r7, r6
    shll2 r2
    shll2 r2
    add #0x3, r6
    mov.b @r6, r1
    or r1, r2
    mov.b r2, @r3
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    add #-0x1, r3
    mov.b @(1, r5), r0
    shll2 r0
    shll2 r0
    mov r0, r2
    mov.b @(1, r6), r0
    or r2, r0
    mov.b r0, @r3
    mov.l @r4, r3
    add #0x1, r3
    mov.l r3, @r4
    mov.b @(2, r5), r0
    add #-0x1, r3
    shll2 r0
    shll2 r0
    mov r0, r2
    mov.b @(2, r6), r0
    or r2, r0
    rts
    mov.b r0, @r3
    .2byte 0xFFFF
    .balign 4
.L_DAT_060539CC_06035DD4:
    .4byte DAT_060539CC
.L_pool_06035DD8:
    .4byte 0x002FC398
.L_pool_06035DDC:
    .4byte 0x002FC234
.L_pool_06035DE0:
    .4byte 0x002FC39A
.L_pool_06035DE4:
    .4byte 0x002FC39B
.L_pool_06035DE8:
    .4byte 0x002FC39D
    /* == Ultimate: attract_save_slct == */
.L_pool_06035DEC:
    .4byte 0x002FC39F
.L_pool_06035DF0:
    .4byte 0x002FC3A2
.L_pool_06035DF4:
    .4byte 0x002FC3A0
.L_pool_06035DF8:
    .4byte 0x002FC3A1
.L_pool_06035DFC:
    .4byte 0x002FD72B
