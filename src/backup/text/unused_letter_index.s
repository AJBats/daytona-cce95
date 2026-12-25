/* unused_letter_index: CCE's 0602C378-0602C3EB
 * The place of character r4 in the letters' picture: 0-9, A-Z, then ' " - and the full stop. 29h
 * for any other. */
    .global unused_letter_index
unused_letter_index:
    mov.l r14, @-r15
    mov #0x30, r3
    extu.b r4, r14
    cmp/ge r3, r14
    bf .L_0602C390
    mov #0x39, r1
    cmp/gt r1, r14
    bt .L_0602C390
    mov.w .L_wpool_0602C3CC, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602C390:
    mov #0x41, r2
    cmp/ge r2, r14
    bf .L_0602C3A4
    mov #0x5A, r1
    cmp/gt r1, r14
    bt .L_0602C3A4
    mov.w .L_wpool_0602C3CE, r0
    add r4, r0
    rts
    mov.l @r15+, r14
.L_0602C3A4:
    mov r14, r0
    cmp/eq #0x22, r0
    bt .L_0602C3C0
    cmp/eq #0x27, r0
    bt .L_0602C3BA
    cmp/eq #0x2D, r0
    bt .L_0602C3C6
    cmp/eq #0x2E, r0
    bt .L_0602C3E0
    bra .L_0602C3E6
    nop
.L_0602C3BA:
    mov #0x24, r0
    rts
    mov.l @r15+, r14
.L_0602C3C0:
    mov #0x25, r0
    rts
    mov.l @r15+, r14
.L_0602C3C6:
    mov #0x26, r0
    rts
    mov.l @r15+, r14
.L_wpool_0602C3CC:
    .2byte 0x00D0
.L_wpool_0602C3CE:
    .2byte 0x00C9
    .balign 4
.L_pool_0602C3D0:
    .4byte COLOUR_RAM
.L_pool_0602C3D4:
    .4byte CHARS_DIGITS
.L_pool_0602C3D8:
    .4byte 0x00000000
.L_pool_0602C3DC:
    .4byte MAP_NBG2
.L_0602C3E0:
    mov #0x27, r0
    rts
    mov.l @r15+, r14
.L_0602C3E6:
    mov #0x29, r0
    rts
    mov.l @r15+, r14
