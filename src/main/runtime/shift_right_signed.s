/* shift_right_signed: CCE's 06008C90-06008D87
 * The compiler's helper for r0 >> r1, the sign kept. */
    .global shift_right_signed
shift_right_signed:
    mov.l r2, @-r15
    cmp/pz r1
    bf/s .L_06008D0A
    mov #0x20, r2
    cmp/ge r2, r1
    bt .L_06008CCC
    mov r0, r2
    rotl r2
    bf .L_06008CB2
.L_06008CA2:
    mov.l .L_modulo_unsigned_steps_06008CC0, r2
    add #-0x18, r1
    add r2, r1
    mov.b @r1, r2
    mov.l .L_pool_06008CC4, r1
    add r2, r1
    jmp @r1
    nop
.L_06008CB2:
    mov #0x8, r2
    cmp/gt r2, r1
    bf .L_06008CA2
    mov.l .L_FUN_06008DB4_06008CC8, r2
    jmp @r2
    nop
    nop
    .balign 4
.L_modulo_unsigned_steps_06008CC0:
    .4byte modulo_unsigned_steps
.L_pool_06008CC4:
    .4byte .L_06008D0E
.L_FUN_06008DB4_06008CC8:
    .4byte FUN_06008DB4
.L_06008CCC:
    shll r0
    bt .L_06008CD6
    mov #0x0, r0
    rts
    mov.l @r15+, r2
.L_06008CD6:
    mov #-0x1, r0
    rts
    mov.l @r15+, r2
FUN_06008CDC:
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
.L_06008D0A:
    rts
    mov.l @r15+, r2
.L_06008D0E:
    swap.w r0, r1
    swap.b r1, r0
    mov #-0x80, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D1A:
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    mov #-0x40, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D30:
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    mov #-0x20, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D44:
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    mov #-0x10, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D56:
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    mov #-0x8, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D66:
    rotl r0
    rotl r0
    rotl r0
    mov #-0x4, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D74:
    rotl r0
    rotl r0
    mov #-0x2, r1
    or r1, r0
    rts
    mov.l @r15+, r2
FUN_06008D80:
    mov #-0x1, r0
    rts
    mov.l @r15+, r2
    .2byte 0x0000
