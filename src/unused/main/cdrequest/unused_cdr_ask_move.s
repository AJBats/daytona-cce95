/* unused_cdr_ask_move: CCE's 0600F1D6-0600F237
 * Asks for sectors to be moved. */
    .global unused_cdr_ask_move
unused_cdr_ask_move:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_cdr_memory_0600F2D0, r14
    add #-0x8, r15
    mov.l @r14, r13
    mov r13, r0
    add #0x18, r0
    mov.l r0, @(4, r15)
    mov.b @(r0, r4), r3
    tst r3, r3
    bt .L_0600F1F8
    mov.l @(4, r15), r2
    add r5, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_0600F1FC
.L_0600F1F8:
    bra .L_0600F22E
    mov #-0x7, r0
.L_0600F1FC:
    mov.w .L_wpool_0600F2C6, r0
    mov.l @(r0, r13), r1
    tst r1, r1
    bt .L_0600F208
    bra .L_0600F22E
    mov #-0x1, r0
.L_0600F208:
    mov.w .L_wpool_0600F2C6, r0
    mov #0x1, r3
    mov.l r3, @(r0, r13)
    add #0x4, r0
    mov.l @r14, r2
    mov.l r4, @(r0, r2)
    mov.l @r14, r3
    add #0x4, r0
    mov.l r5, @(r0, r3)
    mov r15, r4
    mov.l @r14, r3
    add #0x4, r0
    mov.l r6, @(r0, r3)
    add #0x4, r0
    mov.l @r14, r3
    mov.l r7, @(r0, r3)
    bsr cdr_do_move
    nop
    mov #0x0, r0
.L_0600F22E:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
