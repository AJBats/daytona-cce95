/* unused_facing_test: CCE's 0602DFFC-0602E02B
 * Whether a polygon faces the camera, from its corners on the screen; facing_test_mirror turns it
 * round for a mirrored view. */
    .global unused_facing_test
unused_facing_test:
    mov.w @r11+, r1
    mov.w @r10, r3
    mov.w @(2, r12), r0
    mov r1, r5
    mov.w @r11, r6
    add #-0x2, r11
    mov.w @r12, r4
    sub r3, r1
    add #-0x4, r15
    sub r6, r0
    muls.w r1, r0
    sub r5, r4
    mov.w @(2, r10), r0
    mov.w r4, @-r7
    sub r6, r0
    mov.w r0, @-r7
    mac.w @r7+, @r7+
    add #0x4, r15
    sts macl, r0
FUN_0602E022:
    cmp/pz r0
    bf .L_0602E028
    lds.l @r15+, pr
.L_0602E028:
    rts
    nop
