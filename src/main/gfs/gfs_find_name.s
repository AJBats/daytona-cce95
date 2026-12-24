/* gfs_find_name: CCE's 0600CB1E-0600CB71
 * r0 = the place of the name r5 in the list r4, or below 0. */
    .global gfs_find_name
gfs_find_name:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    mov #0x0, r4
    mov.l r11, @-r15
    mov r4, r14
    mov.l r10, @-r15
    mov r6, r11
    sts.l pr, @-r15
    cmp/ge r11, r4
    mov.l .L_compare_text_0600CCCC, r10
    add #-0x4, r15
    mov.l r5, @r15
    bt/s .L_0600CB60
    mov #0x1, r12
.L_0600CB3E:
    mov #0xC, r6
    mov.l @r15, r4
    mov r13, r5
    jsr @r10
    add #0xC, r5
    tst r0, r0
    bf .L_0600CB50
    bra .L_0600CB62
    mov r14, r0
.L_0600CB50:
    mov.b @(11, r13), r0
    extu.b r0, r0
    tst r12, r0
    bf .L_0600CB60
    add #0x1, r14
    cmp/ge r11, r14
    bf/s .L_0600CB3E
    add #0x18, r13
.L_0600CB60:
    mov #-0x1, r0
.L_0600CB62:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
