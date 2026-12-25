/* make_link_wait_cycles: CCE's 0602DAD0-0602DC29
 * Makes the colour cycles of link_wait_flash and link_wait_glow. */
    .global make_link_wait_cycles
make_link_wait_cycles:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l .L_pool_0602DBF4, r10
    add #-0x68, r15
    mov r10, r5
    mov r15, r6
    add #0x4, r6
    mov r6, r4
    mov.l r4, @r15
    mov r4, r13
    add #0x1A, r13
    cmp/hs r13, r4
    bt/s .L_0602DB00
    add #0x4, r5
.L_0602DAF4:
    mov.w @r5, r2
    mov.w r2, @r4
    add #0x2, r4
    cmp/hs r13, r4
    bf/s .L_0602DAF4
    add #0x2, r5
.L_0602DB00:
    mov r10, r5
    mov r13, r4
    mov r6, r14
    add #0x34, r14
    cmp/hs r14, r4
    bt/s .L_0602DB1A
    add #0x1E, r5
.L_0602DB0E:
    mov.w @r5, r3
    mov.w r3, @r4
    add #0x2, r4
    cmp/hs r14, r4
    bf/s .L_0602DB0E
    add #-0x2, r5
.L_0602DB1A:
    mov r10, r5
    mov r14, r4
    mov r6, r7
    add #0x4E, r7
    cmp/hs r7, r4
    bt/s .L_0602DB34
    add #0x4, r5
.L_0602DB28:
    mov.w @r5, r2
    mov.w r2, @r4
    add #0x2, r4
    cmp/hs r7, r4
    bf/s .L_0602DB28
    add #0x2, r5
.L_0602DB34:
    mov.l .L_link_glow_cycles_0602DBF8, r4
    mov #0x1A, r7
    mov.w .L_wpool_0602DBF0, r1
    mov #0x0, r9
    mov r9, r12
    mov r4, r11
    add #-0x34, r11
    add r4, r1
.L_0602DB44:
    mov r12, r14
    shll r14
    mov r14, r5
    mov r1, r4
    cmp/hi r11, r4
    bf/s .L_0602DB68
    add r6, r5
.L_0602DB52:
    mov r14, r0
    mov.w @r5, r3
    add #0x2, r5
    mov.w r3, @(r0, r4)
    add #-0x34, r4
    mov.w @r5, r2
    mov.w r2, @(r0, r4)
    add #-0x34, r4
    cmp/hi r11, r4
    bt/s .L_0602DB52
    add #0x2, r5
.L_0602DB68:
    add #0x1, r12
    cmp/ge r7, r12
    bf .L_0602DB44
    mov r9, r5
    mov.l .L_link_found_cycle_0602DBFC, r14
    mov r9, r4
.L_0602DB74:
    mov r4, r12
    mov r4, r3
    add r14, r3
    mov r6, r0
    mov.w @(r0, r12), r2
    add #0x2, r4
    mov.w r2, @r3
    add #0x2, r5
    mov r4, r12
    mov r4, r3
    mov.w @(r0, r12), r2
    cmp/ge r7, r5
    add r14, r3
    mov.w r2, @r3
    bf/s .L_0602DB74
    add #0x2, r4
    mov.l .L_pool_0602DC00, r5
    mov.l @r15, r4
    cmp/hs r13, r4
    bt .L_0602DBA8
.L_0602DB9C:
    mov.w @r5, r2
    mov.w r2, @r4
    add #0x2, r4
    cmp/hs r13, r4
    bf/s .L_0602DB9C
    add #0x2, r5
.L_0602DBA8:
    mov r10, r5
    mov r13, r4
    mov r6, r7
    add #0x36, r7
    cmp/hs r7, r4
    bt/s .L_0602DBCA
    add #0x1E, r5
.L_0602DBB6:
    mov.w @r5, r3
    mov.w r3, @r4
    add #-0x2, r5
    mov.w @r5, r2
    add #0x2, r4
    mov.w r2, @r4
    add #0x2, r4
    cmp/hs r7, r4
    bf/s .L_0602DBB6
    add #-0x2, r5
.L_0602DBCA:
    mov r9, r7
    mov.l .L_link_flash_cycles_0602DC04, r11
    mov #0xE, r12
    mov.w .L_wpool_0602DBF2, r13
    add r11, r13
.L_0602DBD4:
    mov r7, r14
    shll r14
    mov r14, r5
    mov r11, r4
    cmp/hs r13, r4
    bt/s .L_0602DC14
    add r6, r5
.L_0602DBE2:
    mov r14, r0
    mov.w @r5, r3
    add #0x2, r5
    mov.w r3, @(r0, r4)
    add #0x1C, r4
    bra .L_0602DC08
    nop
.L_wpool_0602DBF0:
    .2byte 0x02A4
.L_wpool_0602DBF2:
    .2byte 0x0188
    .balign 4
.L_pool_0602DBF4:
    .4byte LINK_CABLE_COLOURS_1
.L_link_glow_cycles_0602DBF8:
    .4byte link_glow_cycles
.L_link_found_cycle_0602DBFC:
    .4byte link_found_cycle
.L_pool_0602DC00:
    .4byte LINK_CABLE_COLOURS_2_4
.L_link_flash_cycles_0602DC04:
    .4byte link_flash_cycles
.L_0602DC08:
    mov.w @r5, r2
    mov.w r2, @(r0, r4)
    add #0x1C, r4
    cmp/hs r13, r4
    bf/s .L_0602DBE2
    add #0x2, r5
.L_0602DC14:
    add #0x1, r7
    cmp/ge r12, r7
    bf .L_0602DBD4
    add #0x68, r15
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
