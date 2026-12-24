/* remove_vblank_routine: CCE's 0600584C-06005875
 * Takes r4 out of vblank_routines. */
    .global remove_vblank_routine
remove_vblank_routine:
    mov.l .L_vblank_routines_060058A8, r7
    mov #0x1, r1
    mov r7, r5
    mov r7, r6
    mov r7, r0
    add #0x10, r0
    cmp/hs r0, r5
    bt/s .L_06005872
    mov #0x0, r7
.L_0600585E:
    mov.l @r5, r2
    cmp/eq r4, r2
    bf .L_0600586A
    mov.l r7, @r6
    bra .L_06005872
    mov r7, r1
.L_0600586A:
    add #0x4, r5
    cmp/hs r0, r5
    bf/s .L_0600585E
    add #0x4, r6
.L_06005872:
    rts
    mov r1, r0
