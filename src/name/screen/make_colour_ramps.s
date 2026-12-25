/* make_colour_ramps: CCE's 0602A258-0602A2E3
 * Works out the 30 colours each of those 16 goes through. */
    .global make_colour_ramps
make_colour_ramps:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_colour_ramps_0602A2D4, r4
    mov r4, r14
    mov.w .L_wpool_0602A2D0, r9
    add #0x3C, r14
    mov.l .L_pool_0602A2D8, r10
    add r4, r9
    mov.l .L_make_gradient_0602A2DC, r11
    cmp/hs r9, r14
    mov.l .L_pool_0602A2E0, r12
    bt/s .L_0602A2BE
    mov #0x2, r13
.L_0602A27E:
    mov r13, r8
    mov r10, r0
    mov r14, r5
    mov.w @(r0, r13), r7
    mov r12, r0
    mov.w @(r0, r8), r6
    jsr @r11
    mov #0xF, r4
    add #0x3C, r14
    add #0x2, r13
    mov r13, r8
    mov r10, r0
    mov r14, r5
    mov.w @(r0, r13), r7
    mov r12, r0
    mov.w @(r0, r8), r6
    jsr @r11
    mov #0xF, r4
    add #0x3C, r14
    add #0x2, r13
    mov r13, r8
    mov r10, r0
    mov r14, r5
    mov.w @(r0, r13), r7
    mov r12, r0
    mov.w @(r0, r8), r6
    jsr @r11
    mov #0xF, r4
    add #0x3C, r14
    cmp/hs r9, r14
    bf/s .L_0602A27E
    add #0x2, r13
.L_0602A2BE:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602A2D0:
    .2byte 0x03C0
    .2byte 0xFFFF
    .balign 4
.L_colour_ramps_0602A2D4:
    .4byte colour_ramps
.L_pool_0602A2D8:
    .4byte NAMED_COLOURS_4
.L_make_gradient_0602A2DC:
    .4byte make_gradient
.L_pool_0602A2E0:
    .4byte NAMED_COLOURS_3
