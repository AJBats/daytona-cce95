/* option_colours: CCE's 06032428-0603249D
 * VBlank routine: turns the 16 colours of the lit options. */
    .global option_colours
option_colours:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_menu_ticks_060324E8, r12
    mov.w @r12, r3
    add #0x1, r3
    mov.w r3, @r12
    mov #0x14, r3
    mov.w @r12, r2
    extu.w r2, r2
    cmp/ge r3, r2
    bf/s .L_0603244E
    mov #0x1, r11
    mov #0x0, r1
    mov.w r1, @r12
.L_0603244E:
    mov #0x10, r9
    mov.l .L_set_cycled_colour_060324F0, r10
    mov.w .L_wpool_060324CE, r13
    mov.l .L_option_cycles_1_060324EC, r14
.L_06032456:
    mov r14, r6
    mov.w @r12, r7
    mov #0x14, r5
    extu.w r7, r7
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.w @r12, r7
    mov #0x14, r5
    add #0x28, r14
    extu.w r7, r7
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.w @r12, r7
    mov #0x14, r5
    add #0x28, r14
    extu.w r7, r7
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x3, r11
    add #0x1, r13
    exts.b r11, r3
    cmp/ge r9, r3
    bf/s .L_06032456
    add #0x28, r14
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
