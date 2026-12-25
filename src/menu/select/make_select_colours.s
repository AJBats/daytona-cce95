/* make_select_colours: CCE's 0602A954-0602ACDB
 * Makes the palettes and colour cycles of the select screens from the loaded file's colours. */
    .global make_select_colours
make_select_colours:
    mov.l r14, @-r15
    mov #0x2, r3
    mov.w .L_wpool_0602AACC, r2
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_lit_cycles_0602AAD0, r4
    add #-0x14, r15
    mov.l .L_lit_colours_modem_0602AAD4, r8
    mov r4, r11
    mov.l .L_pool_0602AAD8, r9
    add #0x3C, r11
    mov.l r3, @(4, r15)
    add r2, r4
    mov.l .L_lit_colours_arcade_0602AADC, r10
    mov r4, r3
    mov.l r4, @(8, r15)
    cmp/hs r3, r11
    mov.l .L_make_gradient_0602AAE0, r12
    bt/s .L_0602AA4C
    mov #0xF, r13
.L_0602A986:
    mov.l @(4, r15), r14
    mov r14, r0
    add r9, r0
    mov.l r0, @(12, r15)
    mov.w @r0, r7
    mov r7, r0
    extu.w r7, r7
    mov.w r0, @(16, r15)
    mov.l r7, @r15
    mov.l @r15, r3
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    shar r7
    and r13, r7
    shll8 r7
    shll2 r7
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    and r13, r3
    mov.l @r15, r0
    mov r11, r5
    shll2 r3
    shll2 r3
    shll r3
    or r3, r7
    shar r0
    and #0xF, r0
    or r0, r7
    mov.w @(16, r15), r0
    mov r0, r6
    jsr @r12
    mov #0xF, r4
    mov r14, r3
    add r10, r3
    mov.l r3, @-r15
    mov.l @(16, r15), r4
    mov r8, r3
    mov.w @r4, r4
    add r14, r3
    extu.w r4, r4
    mov r4, r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r13, r2
    shll8 r2
    shll2 r2
    mov r4, r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r13, r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov r4, r0
    shar r0
    and #0xF, r0
    or r0, r2
    mov.w r2, @r3
    add #0x3C, r11
    mov.l .L_lit_colours_link_0602AAE4, r0
    mov.w r2, @(r0, r14)
    mov.l .L_lit_colours_two_player_0602AAE8, r0
    mov.w r2, @(r0, r14)
    mov.l .L_lit_colours_attack_0602AAEC, r0
    mov.w r2, @(r0, r14)
    mov.l @r15+, r1
    mov.w r2, @r1
    mov.l @(4, r15), r3
    add #0x2, r3
    mov.l r3, @(4, r15)
    mov.l @(8, r15), r2
    cmp/hs r2, r11
    bf .L_0602A986
.L_0602AA4C:
    mov.l .L_pool_0602AAF0, r11
    mov #0x8, r7
    mov.l .L_pool_0602AAF4, r14
    mov #0x10, r5
    mov r5, r6
.L_0602AA56:
    mov r6, r4
    mov r6, r3
    add r10, r3
    mov r9, r0
    mov r4, r1
    mov.w @(r0, r4), r2
    add #0x2, r6
    mov.w r2, @r3
    mov r11, r0
    mov.l .L_lit_colours_two_player_0602AAE8, r2
    add r8, r1
    mov.w @(r0, r4), r3
    add r4, r2
    mov.l .L_lit_colours_attack_0602AAEC, r0
    mov.w r3, @(r0, r4)
    mov.l .L_pool_0602AAF8, r0
    mov.w @(r0, r4), r3
    mov.l .L_pool_0602AAFC, r0
    mov.w r3, @r2
    mov.l .L_lit_colours_link_0602AAE4, r2
    add r4, r2
    mov.w @(r0, r4), r3
    mov r14, r0
    mov.w r3, @r2
    mov r6, r2
    mov.w @(r0, r4), r3
    add r10, r2
    mov.w r3, @r1
    mov r6, r4
    mov r9, r0
    mov.w @(r0, r4), r3
    mov.w r3, @r2
    mov r11, r0
    mov.w @(r0, r4), r2
    mov r4, r1
    mov.l .L_lit_colours_attack_0602AAEC, r0
    add #0x2, r7
    mov.w r2, @(r0, r4)
    add r8, r1
    mov.l .L_lit_colours_two_player_0602AAE8, r2
    cmp/ge r5, r7
    mov.l .L_pool_0602AAF8, r0
    add r4, r2
    mov.w @(r0, r4), r3
    mov.w r3, @r2
    mov.l .L_lit_colours_link_0602AAE4, r2
    add r4, r2
    mov.l .L_pool_0602AAFC, r0
    mov.w @(r0, r4), r3
    mov.w r3, @r2
    mov r14, r0
    mov.w @(r0, r4), r3
    mov.w r3, @r1
    bf/s .L_0602AA56
    add #0x2, r6
    mov.l .L_dimmed_cycles_0602AB00, r9
    mov #0x1, r6
    bra .L_0602AB04
    mov #0xE, r4
.L_wpool_0602AACC:
    .2byte 0x01E0
    .2byte 0xFFFF
    .balign 4
.L_lit_cycles_0602AAD0:
    .4byte lit_cycles
.L_lit_colours_modem_0602AAD4:
    .4byte lit_colours_modem
.L_pool_0602AAD8:
    .4byte SELECT_COLOURS_1
.L_lit_colours_arcade_0602AADC:
    .4byte lit_colours_arcade
.L_make_gradient_0602AAE0:
    .4byte make_gradient
.L_lit_colours_link_0602AAE4:
    .4byte lit_colours_link
.L_lit_colours_two_player_0602AAE8:
    .4byte lit_colours_two_player
.L_lit_colours_attack_0602AAEC:
    .4byte lit_colours_attack
.L_pool_0602AAF0:
    .4byte SELECT_COLOURS_0
.L_pool_0602AAF4:
    .4byte SELECT_COLOURS_4
.L_pool_0602AAF8:
    .4byte SELECT_COLOURS_2
.L_pool_0602AAFC:
    .4byte SELECT_COLOURS_3
.L_dimmed_cycles_0602AB00:
    .4byte dimmed_cycles
.L_0602AB04:
    mov.l .L_dimmed_colours_0602ABE8, r14
    mov.l .L_pool_0602ABEC, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf/s .L_0602ABF4
    nop
    mov.l .L_pool_0602ABF0, r11
    mov r6, r10
    mov #0x2, r6
.L_0602AB16:
    mov r6, r8
    mov r6, r3
    add r14, r3
    mov r11, r0
    mov.w @(r0, r8), r7
    extu.w r7, r7
    mov r7, r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r13, r2
    shll8 r2
    shll2 r2
    mov r7, r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r13, r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov r7, r0
    shar r0
    and #0xF, r0
    or r0, r2
    mov.w r2, @r3
    add #0x1, r10
    cmp/ge r4, r10
    bf/s .L_0602AB16
    add #0x2, r6
    mov r4, r6
    mov #0x1C, r4
.L_0602AB6E:
    mov r4, r7
    mov r4, r2
    add r14, r2
    mov r11, r0
    add #0x2, r4
    mov.w @(r0, r7), r3
    add #0x2, r6
    mov.w r3, @r2
    mov r4, r7
    mov.w @(r0, r7), r3
    cmp/ge r5, r6
    mov r4, r2
    add r14, r2
    mov.w r3, @r2
    bf/s .L_0602AB6E
    add #0x2, r4
    mov r9, r13
    mov.w .L_wpool_0602ABE4, r8
    add #0x3C, r13
    add r9, r8
    cmp/hs r8, r13
    bf/s .L_0602ABA0
    mov #0x2, r10
    bra .L_0602ACC0
    nop
.L_0602ABA0:
    mov r10, r9
    mov r14, r0
    mov.w @(r0, r10), r7
    mov r13, r5
    mov r11, r0
    mov.w @(r0, r9), r6
    jsr @r12
    mov #0xF, r4
    add #0x3C, r13
    add #0x2, r10
    mov r10, r9
    mov r14, r0
    mov.w @(r0, r10), r7
    mov r13, r5
    mov r11, r0
    mov.w @(r0, r9), r6
    jsr @r12
    mov #0xF, r4
    add #0x3C, r13
    add #0x2, r10
    mov r10, r9
    mov r14, r0
    mov.w @(r0, r10), r7
    mov r13, r5
    mov r11, r0
    mov.w @(r0, r9), r6
    jsr @r12
    mov #0xF, r4
    add #0x3C, r13
    cmp/hs r8, r13
    bf/s .L_0602ABA0
    add #0x2, r10
    bra .L_0602ACC0
    nop
.L_wpool_0602ABE4:
    .2byte 0x03C0
    .2byte 0xFFFF
    .balign 4
.L_dimmed_colours_0602ABE8:
    .4byte dimmed_colours
.L_pool_0602ABEC:
    .4byte SHARED_MODE
.L_pool_0602ABF0:
    .4byte SELECT_COLOURS_8
.L_0602ABF4:
    mov.l .L_pool_0602ACD8, r10
    mov r6, r11
    mov #0x2, r6
.L_0602ABFA:
    mov r6, r8
    mov r6, r2
    add r14, r2
    mov r10, r0
    mov.w @(r0, r8), r7
    extu.w r7, r7
    mov r7, r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    shar r3
    and r13, r3
    shll8 r3
    shll2 r3
    mov r7, r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r13, r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r3
    mov r7, r0
    shar r0
    and #0xF, r0
    or r0, r3
    mov.w r3, @r2
    add #0x1, r11
    cmp/ge r4, r11
    bf/s .L_0602ABFA
    add #0x2, r6
    mov r4, r6
    mov #0x1C, r4
.L_0602AC52:
    mov r4, r7
    mov r4, r2
    add r14, r2
    mov r10, r0
    add #0x2, r4
    mov.w @(r0, r7), r3
    add #0x2, r6
    mov.w r3, @r2
    mov r4, r7
    mov.w @(r0, r7), r3
    cmp/ge r5, r6
    mov r4, r2
    add r14, r2
    mov.w r3, @r2
    bf/s .L_0602AC52
    add #0x2, r4
    mov r9, r13
    mov.w .L_wpool_0602ACD4, r8
    add #0x3C, r13
    add r9, r8
    cmp/hs r8, r13
    bt/s .L_0602ACC0
    mov #0x2, r11
.L_0602AC80:
    mov r11, r9
    mov r14, r0
    mov.w @(r0, r11), r7
    mov r13, r5
    mov r10, r0
    mov.w @(r0, r9), r6
    jsr @r12
    mov #0xF, r4
    add #0x3C, r13
    add #0x2, r11
    mov r11, r9
    mov r14, r0
    mov.w @(r0, r11), r7
    mov r13, r5
    mov r10, r0
    mov.w @(r0, r9), r6
    jsr @r12
    mov #0xF, r4
    add #0x3C, r13
    add #0x2, r11
    mov r11, r9
    mov r14, r0
    mov.w @(r0, r11), r7
    mov r13, r5
    mov r10, r0
    mov.w @(r0, r9), r6
    jsr @r12
    mov #0xF, r4
    add #0x3C, r13
    cmp/hs r8, r13
    bf/s .L_0602AC80
    add #0x2, r11
.L_0602ACC0:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra blend_player_colours
    mov.l @r15+, r14
.L_wpool_0602ACD4:
    .2byte 0x03C0
    .2byte 0xFFFF
    .balign 4
.L_pool_0602ACD8:
    .4byte SELECT_COLOURS_6
