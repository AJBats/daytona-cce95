/* set_race_layouts: CCE's 06032F98-06032FEF
 * Copies each pad's layout for its type (002FD72B) to where the race reads it (002FC237). */
    .global set_race_layouts
set_race_layouts:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06032FE4, r13
    mov.l .L_pool_06032FE8, r12
    mov.l .L_pool_06032FEC, r4
    mov r4, r14
    mov r4, r11
    add #0x2, r11
    cmp/hs r11, r14
    bt .L_06032FD6
.L_06032FB2:
    bsr pad_layout_group
    mov.b @r13, r4
    extu.b r0, r0
    mov.b @(r0, r12), r3
    add #0x1, r13
    mov.b r3, @r14
    add #0x3, r12
    add #0x1, r14
    bsr pad_layout_group
    mov.b @r13, r4
    extu.b r0, r0
    mov.b @(r0, r12), r3
    add #0x1, r13
    mov.b r3, @r14
    add #0x1, r14
    cmp/hs r11, r14
    bf/s .L_06032FB2
    add #0x3, r12
.L_06032FD6:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_06032FE4:
    .4byte main_pad_types
.L_pool_06032FE8:
    .4byte SHARED_LAYOUTS_BY_PAD
.L_pool_06032FEC:
    .4byte SHARED_LAYOUTS
