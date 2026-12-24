/* add_vblank_routine: CCE's 0600581A-0600584B
 * Puts r4 in the first free place of vblank_routines. r0 = 0 if there was one, else 1. */
    .global add_vblank_routine
add_vblank_routine:
    mov #0x1, r7
    mov.l .L_vblank_routines_060058A8, r5
    mov.l r13, @-r15
    add #-0x4, r15
    mov r5, r6
    mov.l r5, @r15
    mov r5, r1
    add #0x10, r1
    cmp/hs r1, r5
    bt/s .L_06005844
    mov #0x0, r13
.L_06005830:
    mov.l @r5, r0
    tst r0, r0
    bf .L_0600583C
    mov.l r4, @r6
    bra .L_06005844
    mov r13, r7
.L_0600583C:
    add #0x4, r5
    cmp/hs r1, r5
    bf/s .L_06005830
    add #0x4, r6
.L_06005844:
    mov r7, r0
    add #0x4, r15
    rts
    mov.l @r15+, r13
