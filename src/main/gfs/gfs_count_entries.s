/* gfs_count_entries: CCE's 0600B264-0600B2C3
 * r0 = how many entries the folder list r4 has. */
    .global gfs_count_entries
gfs_count_entries:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r13
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_gfs_entry_flags_named_0600B30C, r10
    mov.l .L_gfs_entry_flags_short_0600B310, r11
    bra .L_0600B2A2
    mov #0x0, r14
.L_0600B27C:
    mov.l @r13, r0
    tst r0, r0
    bf .L_0600B28C
    mov.l @(8, r13), r5
    jsr @r11
    mov r14, r4
    bra .L_0600B292
    nop
.L_0600B28C:
    mov.l @(8, r13), r5
    jsr @r10
    mov r14, r4
.L_0600B292:
    mov r0, r4
    tst r12, r4
    bt .L_0600B2A0
    tst r12, r12
    bt .L_0600B2A0
    bra .L_0600B2A8
    nop
.L_0600B2A0:
    add #0x1, r14
.L_0600B2A2:
    mov.l @(4, r13), r3
    cmp/ge r3, r14
    bf .L_0600B27C
.L_0600B2A8:
    mov.l @(4, r13), r1
    cmp/gt r1, r14
    bf .L_0600B2B2
    bra .L_0600B2B6
    mov #0x0, r0
.L_0600B2B2:
    mov r14, r0
    add #0x1, r0
.L_0600B2B6:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
