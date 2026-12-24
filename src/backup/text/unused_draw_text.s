/* unused_draw_text: CCE's 0602C24E-0602C2AB
 * Draws a string with draw_letter. */
    .global unused_draw_text
unused_draw_text:
    mov r5, r0
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r13
    sts.l pr, @-r15
    add #-0xC, r15
    mov.b r0, @(8, r15)
    mov.b r6, @r15
    mov.l r7, @(4, r15)
    bra .L_0602C286
    mov #0x0, r14
.L_0602C266:
    mov r14, r12
    mov.b @(8, r15), r0
    shll r12
    mov.l @(28, r15), r3
    extu.b r0, r0
    mov.l r3, @-r15
    add r0, r12
    mov.l @(8, r15), r7
    mov r12, r5
    mov.b @(4, r15), r0
    mov r0, r6
    mov r13, r0
    bsr FUN_0602C1E2
    mov.b @(r0, r14), r4
    add #0x4, r15
    add #0x1, r14
.L_0602C286:
    mov r13, r0
    mov.b @(r0, r14), r2
    extu.b r2, r2
    tst r2, r2
    bf .L_0602C266
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602C29C:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_pool_0602C2A0:
    .4byte 0x25F00000
.L_pool_0602C2A4:
    .4byte 0x25E00000
.L_pool_0602C2A8:
    .4byte 0x00251330
