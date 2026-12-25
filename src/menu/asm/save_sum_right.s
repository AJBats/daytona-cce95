/* save_sum_right: CCE's 06035998-060359F3
 * The same code as the backup program's save_sum_right.
 * Nothing in the program leads here. */
    .global save_sum_right
save_sum_right:
    mov.l .L_DAT_060539D4_06035A80, r6
    mov r6, r4
    mov.w .L_wpool_06035A72, r1
    add r6, r1
    cmp/hs r1, r4
    bt/s .L_060359C2
    mov #0x0, r5
.L_060359A6:
    mov.b @r4, r2
    extu.b r2, r2
    add r2, r5
    add #0x1, r4
    mov.b @r4, r3
    extu.b r3, r3
    add r3, r5
    add #0x1, r4
    mov.b @r4, r2
    extu.b r2, r2
    add #0x1, r4
    cmp/hs r1, r4
    bf/s .L_060359A6
    add r2, r5
.L_060359C2:
    mov.b @r1, r4
    mov.w .L_wpool_06035A74, r0
    extu.b r4, r4
    mov.b @(r0, r6), r3
    shll16 r4
    shll8 r4
    extu.b r3, r3
    shll16 r3
    or r3, r4
    add #0x1, r0
    mov.b @(r0, r6), r2
    extu.b r2, r2
    shll8 r2
    or r2, r4
    add #0x1, r0
    mov.b @(r0, r6), r3
    extu.b r3, r3
    or r3, r4
    cmp/eq r4, r5
    bf .L_060359EE
    rts
    mov #0x1, r0
.L_060359EE:
    mov #0x0, r0
    rts
    nop
