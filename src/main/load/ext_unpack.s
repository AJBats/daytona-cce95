/* ext_unpack: CCE's 06005A10-06005A61
 * Ours (save_ext): takes them out again. */
    .global ext_unpack
ext_unpack:
    mov.l @r4, r6
    mov.l .L_pool_06005A54, r5
    mov.b @r6, r0
    extu.b r0, r0
    mov r0, r1
    shlr2 r1
    shlr r1
    mov.b r1, @r5  /* 002FC087: byte 0 >> 3 */
    and #0x7, r0
FUN_06005A22:
    shll2 r0
    mov r0, r1
    mov.b @(1, r6), r0
    extu.b r0, r0
    mov r0, r2
    shlr2 r2
    shlr2 r2
    shlr r2
    or r2, r1
    and #0x1F, r0
    mov.b r0, @(2, r5)  /* 002FC089: byte 1 & 31 */
    mov r1, r0
    mov.b r0, @(1, r5)  /* 002FC088: (byte 0 & 7) << 2 | byte 1 >> 5 */
    mov.b @(2, r6), r0
    mov.b r0, @(3, r5)  /* 002FC08A: byte 2 */
    add #0x3, r6
    mov.l .L_pool_06005A58, r5
    mov #0x40, r2
.L_06005A46:
    mov.b @r6+, r0
    mov.b r0, @r5
    dt r2
    bf/s .L_06005A46
    add #0x1, r5
    rts
    mov.l r6, @r4
    .balign 4
.L_pool_06005A54:
    .4byte 0x002FC087
.L_pool_06005A58:
    .4byte 0x002FE7C0
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
