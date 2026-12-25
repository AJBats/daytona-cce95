/* unused_clear_map_box_256: CCE's 06029C9C-06029D01
 * clear_map_box for a 256-colour layer. */
    .global unused_clear_map_box_256
unused_clear_map_box_256:
    mov.l r14, @-r15
    extu.b r4, r14
    mov.l r12, @-r15
    extu.b r5, r12
    mov.l r11, @-r15
    mov #0x7, r11
    mov.w .L_wpool_06029D94, r2
    mov.l r9, @-r15
    mov.l @(24, r15), r0
    shlr8 r0
    mov.l @(20, r15), r3
    and r0, r11
    mov.l @(16, r15), r1
    shlr2 r3
    mov.w .L_wpool_06029D96, r9
    shll8 r11
    shll2 r11
    shll2 r11
    shlr2 r3
    shlr r3
    and r2, r3
    or r3, r11
    shll r14
    mov r12, r3
    shll2 r3
    shll2 r3
    shll2 r3
    shll r3
    add r3, r14
    bra .L_06029CF2
    add r1, r14
.L_06029CDA:
    extu.b r4, r5
    extu.b r6, r0
    cmp/gt r0, r5
    bt/s .L_06029CEE
    mov r14, r1
.L_06029CE4:
    mov.w r11, @r1
    add #0x1, r5
    cmp/gt r0, r5
    bf/s .L_06029CE4
    add #0x2, r1
.L_06029CEE:
    add #0x1, r12
    add r9, r14
.L_06029CF2:
    extu.b r7, r3
    cmp/gt r3, r12
    bf .L_06029CDA
    mov.l @r15+, r9
    mov.l @r15+, r11
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
