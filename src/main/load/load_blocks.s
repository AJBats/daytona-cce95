/* load_blocks: CCE's 06007D94-06007E0D
 * Loads the file r4 to r5 and copies its blocks out. The file starts with how many there are, then
 * a size and an address each; blocks for colour RAM wait for VBlank. */
    .global load_blocks
load_blocks:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_load_file_06007E7C, r3
    add #-0x4, r15
    jsr @r3
    mov r5, r14
    mov.w .L_wpool_06007E78, r8
    mov r14, r12
    mov.l @r12+, r9
    mov #0x0, r10
    mov r9, r3
    shll2 r3
    shll r3
    add r14, r3
    add #0x4, r3
    mov.l r3, @r15
    bra .L_06007DF6
    mov r10, r11
.L_06007DC4:
    mov.l @r12+, r13
    mov.l @r12+, r14
    mov r14, r3
    shlr16 r3
    cmp/eq r8, r3
    bf/s .L_06007DD8
    shlr2 r13
    mov.l .L_wait_vblank_in_06007E80, r3
    jsr @r3
    nop
.L_06007DD8:
    mov #0x0, r2
    cmp/hs r13, r2
    bt/s .L_06007DF4
    mov r10, r4
.L_06007DE0:
    mov.l @r15, r3
    add #0x1, r4
    add #0x4, r3
    cmp/hs r13, r4
    mov.l r3, @r15
    add #-0x4, r3
    mov.l @r3, r2
    mov.l r2, @r14
    bf/s .L_06007DE0
    add #0x4, r14
.L_06007DF4:
    add #0x1, r11
.L_06007DF6:
    cmp/hs r9, r11
    bf .L_06007DC4
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
