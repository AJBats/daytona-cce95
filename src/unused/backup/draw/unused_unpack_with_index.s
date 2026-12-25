/* unused_unpack_with_index: CCE's 0603054C-0603059B
 * Unpacks r4 to the place kept at r6 and writes the address of each thing in it to the table at r5;
 * the list of them is at its end, and the next unpacks over it. */
    .global unused_unpack_with_index
unused_unpack_with_index:
    sts.l pr, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov r5, r11
    mov r6, r9
    mov.l @r9, r5
    mov.l .L_pool_06030598, r0
    jsr @r0
    mov r5, r10
    cmp/pz r0
    bf .L_06030588
    add r0, r10
    add #-0x4, r10
    mov.l @r10, r7
    mov r7, r0
    shll2 r0
    shll r0
    sub r0, r10
    mov.l r10, @r9
    mov r10, r2
.L_06030578:
    mov.l @r2+, r0
    shll2 r0
    mov.l @r2+, r3
    add r10, r3
    dt r7
    bf/s .L_06030578
    mov.l r3, @(r0, r11)
    mov #0x0, r0
.L_06030588:
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_06030598:
    .4byte main_load_file
