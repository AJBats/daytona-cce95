/* section_done: CCE's 0602BEBE-0602C01F
 * A player has crossed the end of a section: its time, the best section's, and the difference to
 * the other's. */
    .global section_done
section_done:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_COURSE_0602BFFC, r2
    mov.b @r2, r10
    mov.l .L_PLAYER_RECORD_0602C004, r1
    mov r10, r3
    mov.l .L_pool_0602C008, r8
    shll2 r10
    mov.l @r1, r14
    shll r10
    mov.l .L_draw_time_0602BFF0, r9
    sub r3, r10
    mov.l .L_pool_0602C000, r3
    exts.b r10, r10
    add r3, r10
    bra .L_0602BFC6
    mov r11, r13
.L_0602BEEE:
    extu.w r13, r2
    mov r10, r3
    add #0x1, r3
    add r3, r2
    extu.w r4, r3
    mov.b @r2, r1
    extu.b r1, r1
    cmp/eq r3, r1
    bf .L_0602BFC4
    bsr time_at_line
    mov.l @(16, r14), r4
    bsr limit_time
    mov r0, r4
    mov.l r0, @(16, r14)
    mov r0, r3
    mov.l @(24, r14), r2
    add r3, r2
    mov.l r2, @(24, r14)
    bsr limit_time
    mov r2, r4
    mov r0, r3
    mov.l r0, @(20, r14)
    mov.l @(32, r14), r4
    bsr limit_time
    add r3, r4
    mov.l r0, @(28, r14)
    extu.w r13, r12
    mov.l .L_pool_0602C00C, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_0602BF40
    shll2 r12
    mov.w @(8, r14), r0
    mov.l .L_pool_0602C010, r2
    extu.w r0, r0
    mov.l @(28, r14), r1
    shll2 r0
    shll2 r0
    add r0, r2
    add r12, r2
    mov.l r1, @r2
.L_0602BF40:
    mov.l .L_pool_0602C014, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_0602BF5C
    cmp/eq #0x1, r0
    bt .L_0602BF5C
    cmp/eq #0x2, r0
    bt .L_0602BF6C
    cmp/eq #0x3, r0
    bt .L_0602BF74
    cmp/eq #0x4, r0
    bt .L_0602BF74
    bra .L_0602BF78
    nop
.L_0602BF5C:
    mov.l .L_pool_0602C018, r2
    mov.b @r2, r1
    tst r1, r1
    bt .L_0602BF78
    bsr time_difference
    mov r13, r4
    bra .L_0602BF78
    nop
.L_0602BF6C:
    bsr time_difference_two_player
    mov r13, r4
    bra .L_0602BF78
    nop
.L_0602BF74:
    bsr time_difference_link
    mov r13, r4
.L_0602BF78:
    mov.l @(16, r14), r3
    mov r8, r0
    mov r14, r2
    add #0x28, r2
    add r12, r2
    mov.l r3, @r2
    mov.l @(r0, r12), r2
    mov.l @(16, r14), r3
    cmp/hi r3, r2
    bf/s .L_0602BF9A
    mov r8, r4
    mov.b @(6, r14), r0
    tst r0, r0
    bf .L_0602BF9A
    mov.l @(16, r14), r3
    add r12, r4
    mov.l r3, @r4
.L_0602BF9A:
    mov r13, r0
    add #0x1, r0
    mov.b r0, @(5, r14)
    mov.b @(5, r14), r0
    mov.b @r10, r3
    cmp/hs r3, r0
    bf .L_0602BFAC
    mov r11, r0
    mov.b r0, @(5, r14)
.L_0602BFAC:
    mov.l .L_pool_0602C01C, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_0602BFC0
    mov #0x0, r7
    extu.w r13, r6
    add #0x17, r6
    mov #0x3, r5
    jsr @r9
    mov.l @(16, r14), r4
.L_0602BFC0:
    bra .L_0602BFD0
    mov.l r11, @(16, r14)
.L_0602BFC4:
    add #0x1, r13
.L_0602BFC6:
    extu.w r13, r2
    mov.b @r10, r3
    extu.b r3, r3
    cmp/ge r3, r2
    bf .L_0602BEEE
.L_0602BFD0:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602BFE2:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602BFE4:
    .4byte LAP_TIMES
.L_pool_0602BFE8:
    .4byte LAP_TIMES_LAST
.L_pool_0602BFEC:
    .4byte HUD_ON
.L_draw_time_0602BFF0:
    .4byte draw_time
.L_pool_0602BFF4:
    .4byte RACE_HAS_NO_END
.L_draw_lap_list_number_0602BFF8:
    .4byte draw_lap_list_number
.L_COURSE_0602BFFC:
    .4byte COURSE
.L_pool_0602C000:
    .4byte DAT_0604EF08
.L_PLAYER_RECORD_0602C004:
    .4byte PLAYER_RECORD
.L_pool_0602C008:
    .4byte SHARED_RACE_SECTIONS
.L_pool_0602C00C:
    .4byte SECTION_TIMES_KEPT
.L_pool_0602C010:
    .4byte RACE_SECTION_TIMES
.L_pool_0602C014:
    .4byte SHARED_MODE
.L_pool_0602C018:
    .4byte TIME_DIFFERENCE_SHOWN
.L_pool_0602C01C:
    .4byte SECTION_TIMES_SHOWN
