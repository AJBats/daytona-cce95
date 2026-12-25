/* unused_put_full_map: CCE's 060285E8-0602867F
 * Copies a full screen's map from r4 to the two pages r5 and r6, adding the character base r7 and
 * the palette on the stack. */
    .global unused_put_full_map
unused_put_full_map:
    mov.l r14, @-r15
    shlr2 r7
    mov.w .L_wpool_06028700, r1
    mov #0x7, r14
    mov.l r13, @-r15
    shlr2 r7
    mov.l r12, @-r15
    shlr r7
    mov.w .L_wpool_060286FE, r13
    mov r6, r12
    mov.l r10, @-r15
    and r7, r13
    mov.l r9, @-r15
    mov #0x0, r10
    mov.l r8, @-r15
    mov r5, r9
    mov.l @(24, r15), r0
    mov #0x18, r8
    shlr8 r0
    and r0, r14
    shll8 r14
    shll2 r14
    shll2 r14
.L_06028616:
    mov r9, r6
    mov r12, r5
    mov #0x40, r7
.L_0602861C:
    mov.w @r4, r3
    add #-0x2, r7
    or r13, r3
    or r14, r3
    mov.w r3, @r6
    add #0x2, r4
    mov.w @r4, r2
    tst r7, r7
    add #0x2, r6
    or r13, r2
    or r14, r2
    mov.w r2, @r6
    add #0x2, r6
    bf/s .L_0602861C
    add #0x2, r4
    mov r8, r6
.L_0602863C:
    mov.w @r4, r3
    add #-0x3, r6
    or r13, r3
    or r14, r3
    mov.w r3, @r5
    add #0x2, r4
    mov.w @r4, r2
    tst r6, r6
    add #0x2, r5
    or r13, r2
    or r14, r2
    add #0x2, r4
    mov.w r2, @r5
    add #0x2, r5
    mov.w @r4, r3
    or r13, r3
    or r14, r3
    mov.w r3, @r5
    add #0x2, r5
    bf/s .L_0602863C
    add #0x2, r4
    add #0x1, r10
    add r1, r12
    mov #0x38, r3
    cmp/ge r3, r10
    bf/s .L_06028616
    add r1, r9
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
