/* select_colours: CCE's 0602EA4E-0602EADF
 * VBlank routine: turns the colours of the lit and the plain items of the select screens. */
    .global select_colours
select_colours:
    mov #0x1E, r5
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_lit_cycle_place_0602EB48, r13
    mov.l .L_lit_cycle_speed_0602EB4C, r1
    mov.l @r1, r3
    mov.b @r13, r2
    add r3, r2
    mov.b r2, @r13
    mov.l .L_rival_cycle_place_0602EB50, r12
    mov.l .L_rival_cycle_speed_0602EB54, r0
    mov.l @r0, r3
    mov.b @r12, r2
    add r3, r2
    mov.b r2, @r12
    mov.b @r13, r3
    extu.b r3, r3
    cmp/gt r5, r3
    bf/s .L_0602EA86
    mov #0x0, r4
    mov.b r4, @r13
.L_0602EA86:
    mov.b @r12, r3
    extu.b r3, r3
    cmp/gt r5, r3
    bf/s .L_0602EA92
    mov #0x1, r14
    mov.b r4, @r12
.L_0602EA92:
    mov.w .L_wpool_0602EB2C, r9
    mov.l .L_set_cycled_colour_0602EB58, r11
.L_0602EA96:
    exts.b r14, r10
    mov.l .L_lit_cycles_0602EB5C, r6
    mov #0x1E, r5
    mov.b @r13, r7
    mov #0x3C, r3
    muls.w r3, r10
    exts.b r14, r8
    extu.b r7, r7
    sts macl, r10
    exts.w r10, r10
    add r10, r6
    mov r8, r4
    jsr @r11
    add r9, r4
    mov #0x1E, r5
    mov.w .L_wpool_0602EB2E, r4
    mov.b @r12, r7
    mov.l .L_rival_cycles_0602EB60, r6
    extu.b r7, r7
    add r10, r6
    jsr @r11
    add r8, r4
    add #0x1, r14
    exts.b r14, r2
    mov #0x8, r3
    cmp/ge r3, r2
    bf .L_0602EA96
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
