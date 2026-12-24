/* pad_pressed_and_repeat: CCE's 0600664A-060067BB
 * Works out one pad's newly pressed buttons and those that repeat while held. */
    .global pad_pressed_and_repeat
pad_pressed_and_repeat:
    mov #0x0, r7
    mov.l r14, @-r15
    mov r7, r14
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    add r5, r13
    mov.l r11, @-r15
    mov #0x0, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    add #-0x4, r15
    mov.l .L_repeat_buttons_060067E0, r10
    mov.w @r4, r9
    mov.w @(6, r4), r0
    add r10, r11
    xor r9, r0
    and r9, r0
    mov.w r0, @(2, r4)
    mov r9, r0
    mov.w r0, @(6, r4)
    mov.w @(2, r4), r0
    mov.l r13, @r15
    mov r0, r8
    bra .L_06006758
    mov r13, r12
.L_06006680:
    extu.w r14, r0
    shll2 r0
    mov.l @(r0, r10), r3
    extu.w r9, r2
    tst r2, r3
    bt .L_060066AC
    extu.w r14, r2
    add r5, r2
    mov.l r2, @r15
    mov.b @r2, r3
    add #0x1, r3
    mov.b r3, @r2
    mov.l @r15, r2
    mov.b @r2, r3
    extu.b r3, r3
    extu.b r6, r2
    cmp/gt r2, r3
    bf .L_060066AE
    mov.b r7, @r12
    mov.l @r11, r2
    bra .L_060066AE
    or r2, r8
.L_060066AC:
    mov.b r7, @r13
.L_060066AE:
    add #0x1, r14
    add #0x1, r13
    add #0x4, r11
    extu.w r14, r0
    shll2 r0
    mov.l @(r0, r10), r3
    extu.w r9, r2
    tst r2, r3
    bt/s .L_060066E2
    add #0x1, r12
    extu.w r14, r2
    add r5, r2
    mov.l r2, @r15
    mov.b @r2, r3
    add #0x1, r3
    mov.b r3, @r2
    mov.l @r15, r2
    mov.b @r2, r3
    extu.b r6, r2
    extu.b r3, r3
    cmp/gt r2, r3
    bf .L_060066E4
    mov.b r7, @r12
    mov.l @r11, r2
    bra .L_060066E4
    or r2, r8
.L_060066E2:
    mov.b r7, @r13
.L_060066E4:
    add #0x1, r14
    add #0x1, r13
    add #0x4, r11
    extu.w r14, r0
    shll2 r0
    extu.w r9, r2
    mov.l @(r0, r10), r3
    tst r2, r3
    bt/s .L_06006718
    add #0x1, r12
    extu.w r14, r2
    add r5, r2
    mov.l r2, @r15
    mov.b @r2, r3
    add #0x1, r3
    mov.b r3, @r2
    mov.l @r15, r2
    mov.b @r2, r3
    extu.b r3, r3
    extu.b r6, r2
    cmp/gt r2, r3
    bf .L_0600671A
    mov.b r7, @r12
    mov.l @r11, r2
    bra .L_0600671A
    or r2, r8
.L_06006718:
    mov.b r7, @r13
.L_0600671A:
    add #0x1, r14
    add #0x1, r13
    add #0x4, r11
    extu.w r14, r0
    shll2 r0
    mov.l @(r0, r10), r3
    extu.w r9, r2
    tst r2, r3
    bt/s .L_0600674E
    add #0x1, r12
    extu.w r14, r2
    add r5, r2
    mov.l r2, @r15
    mov.b @r2, r3
    add #0x1, r3
    mov.b r3, @r2
    mov.l @r15, r2
    mov.b @r2, r3
    extu.b r6, r2
    extu.b r3, r3
    cmp/gt r2, r3
    bf .L_06006750
    mov.b r7, @r12
    mov.l @r11, r2
    bra .L_06006750
    or r2, r8
.L_0600674E:
    mov.b r7, @r13
.L_06006750:
    add #0x1, r14
    add #0x1, r13
    add #0x4, r11
    add #0x1, r12
.L_06006758:
    extu.w r14, r2
    mov #0x9, r3
    cmp/ge r3, r2
    bf .L_06006680
    extu.w r14, r1
    mov #0xD, r3
    cmp/ge r3, r1
    bt .L_060067A6
.L_06006768:
    extu.w r14, r0
    shll2 r0
    mov.l @(r0, r10), r3
    extu.w r9, r2
    tst r2, r3
    bt .L_06006794
    extu.w r14, r2
    add r5, r2
    mov.l r2, @r15
    mov.b @r2, r3
    add #0x1, r3
    mov.b r3, @r2
    mov.l @r15, r2
    mov.b @r2, r3
    extu.b r3, r3
    extu.b r6, r2
    cmp/gt r2, r3
    bf .L_06006796
    mov.b r7, @r12
    mov.l @r11, r2
    bra .L_06006796
    or r2, r8
.L_06006794:
    mov.b r7, @r13
.L_06006796:
    add #0x1, r14
    add #0x1, r13
    add #0x4, r11
    extu.w r14, r2
    mov #0xD, r3
    cmp/ge r3, r2
    bf/s .L_06006768
    add #0x1, r12
.L_060067A6:
    mov r8, r0
    mov.w r0, @(4, r4)
    add #0x4, r15
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
