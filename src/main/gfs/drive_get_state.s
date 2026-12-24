/* drive_get_state: CCE's 0600E18E-0600E24D
 * What the drive is doing, and the sector it is at. */
    .global drive_get_state
drive_get_state:
    sts.l pr, @-r15
    mov.l .L_cdr_get_status_0600E264, r3
    add #-0x14, r15
    mov.l r4, @r15
    mov r15, r4
    mov.l r5, @(4, r15)
    add #0x8, r4
    jsr @r3
    nop
    mov.l @(4, r15), r1
    mov r0, r4
    tst r1, r1
    bt .L_0600E1AC
    mov.l @(4, r15), r3
    mov.l r4, @r3
.L_0600E1AC:
    mov.l @r15, r1
    tst r1, r1
    bt .L_0600E1BC
    mov r15, r2
    mov.l @r15, r3
    add #0x8, r2
    mov.l @(8, r2), r1
    mov.l r1, @r3
.L_0600E1BC:
    mov.l .L_cd_error_0600E268, r3
    mov.l @r3, r4
    tst r4, r4
    bf .L_0600E21A
    mov r15, r0
    add #0x8, r0
    mov.b @r0, r0
    extu.b r0, r0
    and #0xF, r0
    cmp/eq #0x0, r0
    bt .L_0600E1F2
    cmp/eq #0x1, r0
    bt .L_0600E1FA
    cmp/eq #0x2, r0
    bt .L_0600E1FA
    cmp/eq #0x3, r0
    bt .L_0600E202
    cmp/eq #0x4, r0
    bt .L_0600E20A
    cmp/eq #0x5, r0
    bt .L_0600E212
    cmp/eq #0x8, r0
    bt .L_0600E202
    cmp/eq #0x9, r0
    bt .L_0600E244
    bra .L_0600E244
    nop
.L_0600E1F2:
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x2, r0
.L_0600E1FA:
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E202:
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600E20A:
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x2, r0
.L_0600E212:
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600E21A:
    mov r4, r0
    cmp/eq #-0xD, r0
    bf .L_0600E228
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x3, r0
.L_0600E228:
    mov r4, r0
    cmp/eq #-0xE, r0
    bf .L_0600E236
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x4, r0
.L_0600E236:
    mov r4, r0
    cmp/eq #-0x10, r0
    bf .L_0600E244
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov #0x6, r0
.L_0600E244:
    mov #0x5, r0
    add #0x14, r15
    lds.l @r15+, pr
    rts
    nop
