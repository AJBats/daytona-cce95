/* save_sum_right: CCE's 06028C3C-06028C97
 * 1 if the sum of save_buffer's FBDh bytes is the one stored after them. */
    .global save_sum_right
save_sum_right:
    mov.l .L_save_buffer_06028D24, r6
    mov r6, r4
    mov.w .L_wpool_06028D16, r1
    add r6, r1
    cmp/hs r1, r4
    bt/s .L_06028C66
    mov #0x0, r5
.L_06028C4A:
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
    bf/s .L_06028C4A
    add r2, r5
.L_06028C66:
    mov.b @r1, r4
    mov.w .L_wpool_06028D18, r0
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
    bf .L_06028C92
    rts
    mov #0x1, r0
.L_06028C92:
    mov #0x0, r0
    rts
    nop
