/* set_records_page: CCE's 06032FF0-0603304D
 * Sets the records' page: the first one, or the last race's mode, course and race type. */
    .global set_records_page
set_records_page:
    mov.l .L_records_page_060330A0, r5
    mov r5, r7
    mov.l .L_pool_060330A4, r2
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_0603302A
    mov r5, r6
    mov r6, r4
    mov.l .L_records_page_first_060330A8, r5
    mov r7, r6
    add #0x3, r6
    cmp/hs r6, r4
    bt .L_0603304A
.L_0603300A:
    mov.b @r5, r2
    mov.b r2, @r4
    add #0x1, r5
    mov.b @r5, r3
    add #0x1, r4
    mov.b r3, @r4
    add #0x1, r5
    mov.b @r5, r2
    add #0x1, r4
    mov.b r2, @r4
    add #0x1, r4
    cmp/hs r6, r4
    bf/s .L_0603300A
    add #0x1, r5
    bra .L_0603304A
    nop
.L_0603302A:
    mov #0x2, r0
    mov.l .L_pool_060330AC, r3
    mov.b @r3, r4
    exts.b r4, r1
    cmp/ge r0, r1
    bt .L_0603303A
    bra .L_0603303E
    mov.b r4, @r6
.L_0603303A:
    mov #0x0, r2
    mov.b r2, @r6
.L_0603303E:
    mov.l .L_pool_060330B0, r3
    mov.b @r3, r0
    mov.b r0, @(1, r5)
    mov.l .L_pool_060330B4, r0
    mov.b @r0, r0
    mov.b r0, @(2, r5)
.L_0603304A:
    rts
    nop
