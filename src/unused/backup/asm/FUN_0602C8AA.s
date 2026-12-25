/* FUN_0602C8AA: CCE's 0602C8AA-0602C915
 * Nothing in the program leads here. */
    .global FUN_0602C8AA
FUN_0602C8AA:
    mov r5, r0
    sts.l pr, @-r15
    add #-0x10, r15
    mov.b r4, @r15
    mov.b r0, @(12, r15)
    mov r6, r0
    mov.b r0, @(4, r15)
    mov.l r7, @(8, r15)
    mov.b @r15, r4
    bsr unused_letter_index
    nop
    extu.b r0, r0
    mov #0xC, r2
    cmp/ge r2, r0
    bt .L_0602C90E
    mov.l .L_pool_0602C9C4, r3
    mov #0x3, r2
    mov.l @(20, r15), r1
    mov #0x14, r0
    or r3, r1
    mov #0x2, r3
    mov.l r1, @-r15
    mov.l .L_pool_0602C9C8, r1
    mov.l r1, @-r15
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x20, r0
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(32, r15), r2
    mov #0x20, r0
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r4
    bsr unused_lap_character_index
    nop
    extu.b r0, r0
    mov.l .L_pool_0602C9CC, r4
    mov #0x0, r5
    mov r0, r3
    shll r0
    add r3, r0
    mov r0, r6
    bsr put_box
    mov.l @r15+, r7
    add #0x1C, r15
.L_0602C90E:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
