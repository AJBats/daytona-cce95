/* shift_right: CCE's 06008DA8-06008E47
 * The compiler's helper for r0 >> r1, unsigned. */
    .global shift_right
shift_right:
    mov.l r2, @-r15
    cmp/pz r1
    bf/s .L_06008DE0
    mov #0x20, r2
    cmp/ge r2, r1
    bt .L_06008DCC
FUN_06008DB4:
    mov.l .L_shift_right_steps_06008DC8, r2
    add r1, r2
    mov.b @r2, r2
    mov.l .L_pool_06008DC4, r1
    add r2, r1
    jmp @r1
    nop
    nop
    .balign 4
.L_pool_06008DC4:
    .4byte .L_06008DD2
.L_shift_right_steps_06008DC8:
    .4byte shift_right_steps
.L_06008DCC:
    mov #0x0, r0
    rts
    mov.l @r15+, r2
.L_06008DD2:
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
.L_06008DE0:
    rts
    mov.l @r15+, r2
FUN_06008DE4:
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr8 r0
    rts
    mov.l @r15+, r2
FUN_06008DF8:
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr r0
    shlr16 r0
    rts
    mov.l @r15+, r2
FUN_06008E0C:
    shlr r0
    shlr r0
    shlr r0
    shlr8 r0
    shlr16 r0
    rts
    mov.l @r15+, r2
FUN_06008E1A:
    rotl r0
    rotl r0
    rotl r0
    rotl r0
    and #0xF, r0
    rts
    mov.l @r15+, r2
FUN_06008E28:
    rotl r0
    rotl r0
    rotl r0
    and #0x7, r0
    rts
    mov.l @r15+, r2
FUN_06008E34:
    rotl r0
    rotl r0
    and #0x3, r0
    rts
    mov.l @r15+, r2
FUN_06008E3E:
    rotl r0
    and #0x1, r0
    rts
    mov.l @r15+, r2
    .2byte 0x0000
