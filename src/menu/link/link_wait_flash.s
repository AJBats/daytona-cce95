/* link_wait_flash: CCE's 0602DC7A-0602DCDB
 * VBlank routine: turns 14 colours of the waiting screen by its countdown. */
    .global link_wait_flash
link_wait_flash:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x1F, r13
    mov.l .L_link_flash_cycles_0602DD50, r4
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov r4, r14
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0602DD3E, r9
    mov.l .L_set_cycled_colour_0602DD54, r10
    add r4, r9
    mov.l .L_select_countdown_0602DD58, r11
    cmp/hs r9, r14
    bt/s .L_0602DCCC
    mov #0x3, r12
.L_0602DC9C:
    mov.l @r11, r1
    mov.l .L_pool_0602DD5C, r2
    jsr @r2
    mov r12, r0
    mov r0, r7
    mov r14, r6
    mov #0xE, r5
    jsr @r10
    mov r13, r4
    add #-0x1, r13
    mov.l @r11, r1
    add #0x1C, r14
    mov.l .L_pool_0602DD5C, r3
    jsr @r3
    mov r12, r0
    mov r0, r7
    mov r14, r6
    mov #0xE, r5
    jsr @r10
    mov r13, r4
    add #0x1C, r14
    cmp/hs r9, r14
    bf/s .L_0602DC9C
    add #-0x1, r13
.L_0602DCCC:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
