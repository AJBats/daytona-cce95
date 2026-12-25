/* link_found_flash: CCE's 0602DD6C-0602DDC9
 * VBlank routine: flashes 32 colours when the other console is found. */
    .global link_found_flash
link_found_flash:
    mov.l r14, @-r15
    mov #0x2, r14
    mov.l r13, @-r15
    mov #0x12, r13
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov #0x10, r9
    mov.l .L_link_found_cycle_0602DEFC, r10
    mov.l .L_link_flash_ticks_0602DF00, r11
    mov.l .L_set_cycled_colour_0602DF04, r12
.L_0602DD86:
    mov r10, r6
    mov.l @r11, r7
    mov #0x1A, r5
    jsr @r12
    mov r14, r4
    mov.l @r11, r7
    mov r10, r6
    mov #0x1A, r5
    jsr @r12
    mov r13, r4
    add #0x1, r13
    mov.l @r11, r7
    mov r10, r6
    add #0x1, r14
    mov #0x1A, r5
    jsr @r12
    mov r14, r4
    mov.l @r11, r7
    mov r10, r6
    mov #0x1A, r5
    jsr @r12
    mov r13, r4
    add #0x1, r14
    cmp/ge r9, r14
    bf/s .L_0602DD86
    add #0x1, r13
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
