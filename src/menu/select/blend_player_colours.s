/* blend_player_colours: CCE's 0602ACDC-0602B69F
 * Makes the two players' palettes for the link modes, each colour halfway to one mark colour. */
    .global blend_player_colours
blend_player_colours:
    mov.l r14, @-r15
    mov #0x10, r6
    mov.l .L_pool_0602B060, r5
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x1, r11
    mov.l .L_pool_0602B064, r3
    mov #0x2, r10
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l macl, @-r15
    add #-0x18, r15
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bt/s .L_0602AD04
    mov #0x1F, r4
    bra .L_0602B1B8
    nop
.L_0602AD04:
    mov.l .L_pool_0602B068, r0
    mov #0x1F, r7
    mov.l .L_lit_colours_modem_0602B06C, r9
    mov #0x1F, r13
    mov.w @r0, r0
    mov #0x1F, r14
    mov.w r0, @(12, r15)
    and r0, r7
    mov.w @(12, r15), r0
    mov r11, r8
    extu.w r0, r0
    mov r10, r12
    mov.l r0, @(8, r15)
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r0, r13
    mov.l @(8, r15), r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r0, r14
.L_0602AD42:
    mov #0x0, r1
    mov.l r12, @(4, r15)
    mov.l .L_rival_colours_modem_0602B070, r0
    add r12, r0
    mov.l r0, @-r15
    mov.l @(8, r15), r3
    add r9, r3
    mov.w @r3, r2
    extu.w r14, r3
    extu.w r2, r2
    mov.l r2, @(4, r15)
    mov.l r3, @(12, r15)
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
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @(4, r15), r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    extu.w r13, r3
    mov.l r3, @(16, r15)
    add r3, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @(4, r15), r1
    extu.w r7, r3
    mov.l r3, @(20, r15)
    mov #0x0, r0
    and r4, r1
    add r3, r1
    cmp/gt r1, r0
    addc r0, r1
    mov.l .L_rival_colours_modem_0602B070, r0
    shar r1
    or r1, r2
    or r5, r2
    mov.l @r15+, r1
    add #0x2, r12
    mov.w r2, @r1
    mov.l r12, @(4, r15)
    mov r12, r3
    add r9, r3
    mov.w @r3, r2
    mov #0x0, r1
    extu.w r2, r2
    mov.l r2, @r15
    mov.l @(8, r15), r3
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
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    mov.l @(12, r15), r3
    addc r1, r2
    mov.l @r15, r1
    shar r2
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    mov.l @(16, r15), r3
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    mov.l .L_rival_colours_modem_0602B070, r0
    add #0x2, r12
    mov.l r12, @(4, r15)
    mov r12, r3
    add r9, r3
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    shar r2
    shar r2
    shar r2
    shar r2
    mov.l @(8, r15), r3
    mov #0x0, r1
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    mov.l @(12, r15), r3
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @r15, r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    add #0x3, r8
    mov.l @(16, r15), r3
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    extu.b r8, r2
    cmp/ge r6, r2
    bt/s .L_0602AEA4
    add #0x2, r12
    bra .L_0602AD42
    nop
.L_0602AEA4:
    mov.l .L_pool_0602B074, r8
    mov r11, r0
    mov.l .L_rival_colours_modem_lit_0602B078, r9
    mov r10, r12
    mov.b r0, @(8, r15)
.L_0602AEAE:
    mov r9, r0
    mov.l r12, @(20, r15)
    mov #0x0, r1
    add r12, r0
    mov.l r0, @-r15
    mov.l @(24, r15), r3
    add r8, r3
    mov.w @r3, r2
    extu.w r14, r3
    extu.w r2, r2
    mov.l r2, @(8, r15)
    mov.l r3, @(16, r15)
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
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @(8, r15), r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    extu.w r13, r3
    mov.l r3, @(20, r15)
    add r3, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @(8, r15), r1
    extu.w r7, r3
    mov.l r3, @(4, r15)
    mov #0x0, r0
    and r4, r1
    add r3, r1
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    or r1, r2
    mov.l @r15+, r1
    or r5, r2
    mov.w r2, @r1
    mov.b @(8, r15), r0
    add #0x1, r0
    mov.b r0, @(8, r15)
    add #0x2, r12
    mov r9, r0
    mov.l r12, @(20, r15)
    mov r12, r3
    add r8, r3
    mov #0x0, r1
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @(4, r15)
    shar r2
    mov.l @(12, r15), r3
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    addc r1, r2
    mov.l @(4, r15), r1
    shar r2
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    mov.l @(16, r15), r3
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    mov.l @r15, r3
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @(4, r15), r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    add #0x2, r12
    mov.b @(8, r15), r0
    mov r12, r3
    add #0x1, r0
    add r8, r3
    mov.b r0, @(8, r15)
    mov r9, r0
    mov.l r12, @(20, r15)
    mov.w @r3, r2
    extu.w r2, r2
    mov #0x0, r1
    mov.l r2, @(4, r15)
    shar r2
    mov.l @(12, r15), r3
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    mov.l @(16, r15), r3
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @(4, r15), r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    mov.l @r15, r3
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @(4, r15), r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    mov.b @(8, r15), r0
    add #0x1, r0
    mov.b r0, @(8, r15)
    extu.b r0, r0
    cmp/ge r6, r0
    bt/s .L_0602B020
    add #0x2, r12
    bra .L_0602AEAE
    nop
.L_0602B020:
    mov.l .L_rival_colours_modem_player_2_0602B07C, r8
    mov r11, r9
    mov r10, r12
    mov.l .L_pool_0602B080, r10
.L_0602B028:
    mov.l r12, @(4, r15)
    mov r8, r0
    add r12, r0
    mov #0x0, r1
    mov.l r0, @-r15
    mov.l @(8, r15), r3
    add r10, r3
    mov.w @r3, r2
    extu.w r2, r2
    extu.w r14, r3
    mov.l r2, @(4, r15)
    shar r2
    mov.l r3, @(16, r15)
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    bra .L_0602B084
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B060:
    .4byte 0x00008000
.L_pool_0602B064:
    .4byte SHARED_MODE
.L_pool_0602B068:
    .4byte SELECT_COLOURS_8_LAST
.L_lit_colours_modem_0602B06C:
    .4byte lit_colours_modem
.L_rival_colours_modem_0602B070:
    .4byte rival_colours_modem
.L_pool_0602B074:
    .4byte SELECT_COLOURS_4
.L_rival_colours_modem_lit_0602B078:
    .4byte rival_colours_modem_lit
.L_rival_colours_modem_player_2_0602B07C:
    .4byte rival_colours_modem_player_2
.L_pool_0602B080:
    .4byte XBAND_HAND_COLOURS
.L_0602B084:
    addc r1, r2
    shar r2
    mov.l @(4, r15), r1
    extu.w r13, r3
    mov.l r3, @(20, r15)
    mov #0x0, r0
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @(4, r15), r1
    extu.w r7, r3
    mov.l r3, @(12, r15)
    mov #0x0, r0
    and r4, r1
    add r3, r1
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    or r1, r2
    mov.l @r15+, r1
    add #0x2, r12
    or r5, r2
    mov r8, r0
    mov.w r2, @r1
    mov r12, r3
    mov.l r12, @(4, r15)
    mov #0x0, r1
    add r10, r3
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    mov.l @(12, r15), r3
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
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @r15, r1
    shll8 r2
    shll2 r2
    shar r1
    mov.l @(16, r15), r3
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    mov.l @(8, r15), r3
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    add #0x2, r12
    mov r8, r0
    mov.l r12, @(4, r15)
    mov r12, r3
    add r10, r3
    mov #0x0, r1
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    shar r2
    mov.l @(12, r15), r3
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    mov.l @(16, r15), r3
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @r15, r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    mov.l @(8, r15), r3
    add #0x3, r9
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    extu.b r9, r2
    cmp/ge r6, r2
    bt/s .L_0602B1B4
    add #0x2, r12
    bra .L_0602B028
    nop
.L_0602B1B4:
    bra .L_0602B4C2
    nop
.L_0602B1B8:
    mov.l .L_pool_0602B55C, r0
    mov #0x1F, r7
    mov.l .L_lit_colours_link_0602B560, r8
    mov #0x1F, r13
    mov.w @r0, r0
    mov #0x1F, r14
    mov.w r0, @(12, r15)
    and r0, r7
    mov.w @(12, r15), r0
    mov r11, r9
    extu.w r0, r0
    mov r10, r12
    mov.l r0, @(8, r15)
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r0, r13
    mov.l @(8, r15), r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r0, r14
.L_0602B1F6:
    mov #0x0, r1
    mov.l r12, @(4, r15)
    mov.l .L_rival_colours_link_0602B564, r0
    add r12, r0
    mov.l r0, @-r15
    mov.l @(8, r15), r3
    add r8, r3
    mov.w @r3, r2
    extu.w r14, r3
    extu.w r2, r2
    mov.l r2, @(4, r15)
    mov.l r3, @(12, r15)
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
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @(4, r15), r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    extu.w r13, r3
    mov.l r3, @(16, r15)
    add r3, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @(4, r15), r1
    extu.w r7, r3
    mov.l r3, @(20, r15)
    mov #0x0, r0
    and r4, r1
    add r3, r1
    cmp/gt r1, r0
    addc r0, r1
    mov.l .L_rival_colours_link_0602B564, r0
    shar r1
    or r1, r2
    or r5, r2
    mov.l @r15+, r1
    add #0x2, r12
    mov.w r2, @r1
    mov.l r12, @(4, r15)
    mov r12, r3
    add r8, r3
    mov.w @r3, r2
    mov #0x0, r1
    extu.w r2, r2
    mov.l r2, @r15
    mov.l @(8, r15), r3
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
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    mov.l @(12, r15), r3
    addc r1, r2
    mov.l @r15, r1
    shar r2
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    mov.l @(16, r15), r3
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    mov.l .L_rival_colours_link_0602B564, r0
    add #0x2, r12
    mov.l r12, @(4, r15)
    mov r12, r3
    add r8, r3
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    shar r2
    shar r2
    shar r2
    shar r2
    mov.l @(8, r15), r3
    mov #0x0, r1
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    mov.l @(12, r15), r3
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @r15, r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    add #0x3, r9
    mov.l @(16, r15), r3
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    extu.b r9, r2
    cmp/ge r6, r2
    bt/s .L_0602B358
    add #0x2, r12
    bra .L_0602B1F6
    nop
.L_0602B358:
    mov.l .L_pool_0602B568, r8
    mov r11, r9
    mov r10, r12
    mov.l .L_rival_colours_link_lit_0602B56C, r10
.L_0602B360:
    mov.l r12, @(4, r15)
    mov r10, r0
    add r12, r0
    mov #0x0, r1
    mov.l r0, @-r15
    mov.l @(8, r15), r3
    add r8, r3
    mov.w @r3, r2
    extu.w r2, r2
    extu.w r14, r3
    mov.l r2, @(4, r15)
    shar r2
    mov.l r3, @(12, r15)
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    addc r1, r2
    mov.l @(4, r15), r1
    shar r2
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    extu.w r13, r3
    add r3, r1
    mov.l r3, @(16, r15)
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    extu.w r7, r3
    mov.l @(4, r15), r1
    mov #0x0, r0
    mov.l r3, @(20, r15)
    add #0x2, r12
    and r4, r1
    add r3, r1
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    or r1, r2
    mov.l @r15+, r1
    mov r10, r0
    or r5, r2
    mov.w r2, @r1
    mov.l r12, @(4, r15)
    mov r12, r3
    add r8, r3
    mov #0x0, r1
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    shar r2
    mov.l @(8, r15), r3
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    mov.l @(12, r15), r3
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @r15, r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    mov.l @(16, r15), r3
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    add #0x2, r12
    mov.l r12, @(4, r15)
    mov r10, r0
    mov r12, r3
    add r8, r3
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @r15
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    mov.l @(8, r15), r3
    mov #0x0, r1
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r4, r2
    add r3, r2
    cmp/gt r2, r1
    mov.l @(12, r15), r3
    addc r1, r2
    mov.l @r15, r1
    shar r2
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    add #0x3, r9
    mov.l @r15, r1
    and r4, r1
    mov.l @(16, r15), r3
    add r3, r1
    mov #0x0, r3
    cmp/gt r1, r3
    addc r3, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @(r0, r12)
    extu.b r9, r2
    cmp/ge r6, r2
    bt/s .L_0602B4C2
    add #0x2, r12
    bra .L_0602B360
    nop
.L_0602B4C2:
    mov #0x10, r0
    mov.l .L_lit_cycles_0602B570, r9
    mov.b r11, @(r0, r15)
    mov.l .L_rival_cycles_0602B574, r10
.L_0602B4CA:
    mov #0x0, r11
    mov r11, r6
    mov #0x10, r0
    mov.b @(r0, r15), r12
    mov #0x3C, r3
    extu.b r12, r12
    muls.w r3, r12
    sts macl, r12
    exts.w r12, r12
.L_0602B4DC:
    mov.l r6, @(4, r15)
    mov r12, r3
    mov r12, r2
    add r10, r2
    add r6, r2
    add r9, r3
    mov.l r2, @-r15
    extu.w r14, r0
    mov.l @(8, r15), r1
    add r1, r3
    mov.w @r3, r3
    mov #0x0, r1
    extu.w r3, r3
    mov.l r3, @(4, r15)
    mov.l r0, @(12, r15)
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
    and r4, r3
    add r0, r3
    cmp/gt r3, r1
    addc r1, r3
    shar r3
    shll8 r3
    shll2 r3
    mov.l @(4, r15), r1
    extu.w r13, r8
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r8, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    shll2 r1
    shll2 r1
    shll r1
    or r1, r3
    mov r3, r2
    mov.l @(4, r15), r1
    extu.w r7, r0
    mov.l r0, @(16, r15)
    and r4, r1
    mov r1, r3
    add r0, r3
    mov #0x0, r1
    cmp/gt r3, r1
    addc r1, r3
    shar r3
    or r3, r2
    bra .L_0602B578
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B55C:
    .4byte SELECT_COLOURS_6_LAST
.L_lit_colours_link_0602B560:
    .4byte lit_colours_link
.L_rival_colours_link_0602B564:
    .4byte rival_colours_link
.L_pool_0602B568:
    .4byte SELECT_COLOURS_3
.L_rival_colours_link_lit_0602B56C:
    .4byte rival_colours_link_lit
.L_lit_cycles_0602B570:
    .4byte lit_cycles
.L_rival_cycles_0602B574:
    .4byte rival_cycles
.L_0602B578:
    mov.l @r15+, r3
    add #0x2, r6
    or r5, r2
    mov r6, r1
    mov.w r2, @r3
    mov r12, r2
    mov.l r6, @(4, r15)
    mov r12, r3
    add r10, r2
    add r6, r2
    add r9, r3
    add r1, r3
    mov.w @r3, r3
    mov #0x0, r1
    extu.w r3, r3
    mov.l r3, @r15
    mov.l @(8, r15), r0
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
    and r4, r3
    add r0, r3
    cmp/gt r3, r1
    addc r1, r3
    shar r3
    mov.l @r15, r1
    mov #0x0, r0
    shll8 r3
    shll2 r3
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r8, r1
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    mov.l @(12, r15), r0
    add #0x2, r6
    shll2 r1
    shll2 r1
    shll r1
    or r1, r3
    mov.l @r15, r1
    and r4, r1
    add r0, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    or r1, r3
    or r5, r3
    mov.w r3, @r2
    mov r12, r3
    add r10, r3
    mov.l r6, @(4, r15)
    mov r12, r2
    add r6, r3
    add r9, r2
    mov r6, r1
    add r1, r2
    mov.w @r2, r2
    mov #0x0, r1
    extu.w r2, r2
    mov.l r2, @r15
    mov.l @(8, r15), r0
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
    and r4, r2
    add r0, r2
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l @r15, r1
    shll8 r2
    shll2 r2
    shar r1
    shar r1
    shar r1
    shar r1
    shar r1
    and r4, r1
    add r8, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    mov.l @(12, r15), r0
    add #0x3, r11
    shll2 r1
    shll2 r1
    shll r1
    or r1, r2
    mov.l @r15, r1
    and r4, r1
    add r0, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    or r1, r2
    or r5, r2
    mov.w r2, @r3
    extu.b r11, r3
    mov #0x1E, r2
    cmp/ge r2, r3
    bt/s .L_0602B676
    add #0x2, r6
    bra .L_0602B4DC
    nop
.L_0602B676:
    mov #0x10, r0
    mov.b @(r0, r15), r1
    mov #0x8, r3
    add #0x1, r1
    mov #0x10, r0
    mov.b r1, @(r0, r15)
    extu.b r1, r1
    cmp/ge r3, r1
    bt .L_0602B68C
    bra .L_0602B4CA
    nop
.L_0602B68C:
    add #0x18, r15
    lds.l @r15+, macl
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
