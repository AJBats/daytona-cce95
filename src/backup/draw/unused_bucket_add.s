/* unused_bucket_add: CCE's 0602E166-0602E1A3
 * Puts a VDP1 command in the depth bucket for r4, linked after the last one there. */
    .global unused_bucket_add
unused_bucket_add:
    mov.l @(32, r14), r2
    mov #-0x8, r1
    shlr8 r4
    shlr2 r4
    and r1, r4
    add r4, r2
    mov.w @r2, r1
    tst r1, r1
    bt/s .L_0602E192
    extu.w r0, r3
    mov.w @(2, r2), r0
    mov.l .L_pool_0602E1A0, r1
    shll2 r0
    shll r0
    add r0, r1
    mov r3, r0
    mov.w r0, @(2, r1)
    mov.b @(155, gbr), r0
    add #-0x4, r0
    add r3, r0
    rts
    mov.w r0, @(2, r2)
.L_0602E192:
    mov.w r0, @r2
    mov.b @(155, gbr), r0
    add #-0x4, r0
    add r3, r0
    rts
    mov.w r0, @(2, r2)
    .2byte 0x0000
    .balign 4
.L_pool_0602E1A0:
    .4byte 0x0601B000
