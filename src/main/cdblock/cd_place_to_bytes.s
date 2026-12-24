/* cd_place_to_bytes: CCE's 06009F54-06009FAD
 * Writes a place on the disc (sector, or track and index) as the three bytes a command takes. */
    .global cd_place_to_bytes
cd_place_to_bytes:
    mov.l @r4, r0
    mov #0x0, r1
    mov r5, r6
    add #0x1, r6
    mov r5, r7
    cmp/eq #0x0, r0
    bt/s .L_06009FA4
    add #0x2, r7
    cmp/eq #0x1, r0
    bt .L_06009F7E
    cmp/eq #0x2, r0
    bt .L_06009F74
    cmp/eq #0x3, r0
    bt .L_06009F9A
    bra .L_06009FA4
    nop
.L_06009F74:
    mov.b r1, @r5
    mov.b @(4, r4), r0
    mov.b r0, @r6
    bra .L_06009F96
    mov.b @(5, r4), r0
.L_06009F7E:
    mov r4, r0
    add #0x4, r0
    mov r4, r3
    mov.b @(1, r0), r0
    add #0x4, r3
    or #0x80, r0
    mov.b r0, @r5
    mov.b @(2, r3), r0
    mov r4, r3
    mov.b r0, @r6
    add #0x4, r3
    mov.b @(3, r3), r0
.L_06009F96:
    rts
    mov.b r0, @r7
.L_06009F9A:
    mov.w .L_wpool_0600A004, r4
    mov.b r4, @r5
    mov.b r4, @r6
    rts
    mov.b r4, @r7
.L_06009FA4:
    mov.b r1, @r5
    mov.b r1, @r6
    mov.b r1, @r7
    rts
    nop
