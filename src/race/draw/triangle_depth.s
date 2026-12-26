/* triangle_depth: CCE's 06045D80-06045E05
 * quad_depth for a triangle. */
    .global triangle_depth
triangle_depth:
    mov.l @(4, r12), r6
    and #0xE, r0
    mov.l @(4, r11), r5
    mov r0, r1
    mova .L_pool_06045DFC, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_06045DFC:  /* the table below counts from here */
.L_06045D90:
    mov.l .L_pool_06045DEC, r0
    add r5, r4
    add r6, r4
    dmuls.l r0, r4
    rts
    sts mach, r4
.L_06045D9C:
    cmp/ge r6, r4
    bf .L_06045DA2
    mov r6, r4
.L_06045DA2:
    cmp/ge r5, r4
    bf xref_06045D38
    rts
    mov r5, r4
.L_06045DAA:
    cmp/ge r6, r4
    bt .L_06045DB0
    mov r6, r4
.L_06045DB0:
    cmp/ge r5, r4
    bt xref_06045D38
    rts
    mov r5, r4
.L_06045DB8:
    cmp/ge r6, r4
    bt .L_06045DBE
    mov r6, r4
.L_06045DBE:
    cmp/ge r5, r4
    bt .L_06045DC4
    mov r5, r4
.L_06045DC4:
    mov #0x4, r1
    shll16 r1
    rts
    add r1, r4
.L_06045DCC:
    sts.l pr, @-r15
    bsr .L_06045DAA
    nop
    mov.l .L_pool_06045DE8, r0
    cmp/gt r4, r0
    bt .L_06045DDA
    mov r0, r4
.L_06045DDA:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_06045DE0:
    .4byte DAT_06045CC2
.L_pool_06045DE4:
    .4byte DAT_0604680E
.L_pool_06045DE8:
    .4byte 0x013FE000
.L_pool_06045DEC:
    .4byte 0x55555555
.L_pool_06045DF0:
    stc sr, r0
.L_wpool_06045DF2:
    .2byte 0x000E
.L_wpool_06045DF4:
    .2byte 0x0026
.L_wpool_06045DF6:
    .2byte 0x003A
.L_wpool_06045DF8:
    .2byte 0x0054
    nop
    .balign 4
.L_pool_06045DFC:
    .2byte .L_06045D90 - .L_base_06045DFC
    .2byte .L_06045D9C - .L_base_06045DFC
    .2byte .L_06045DAA - .L_base_06045DFC
    .2byte .L_06045DB8 - .L_base_06045DFC
    .2byte .L_06045DCC - .L_base_06045DFC
    .balign 4
