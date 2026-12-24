/* cdr_flag_set: CCE's 0601001A-0601003F
 * r0 = 1 if any of the bits r4 is set in HIRQ. */
    .global cdr_flag_set
cdr_flag_set:
    sts.l pr, @-r15
    mov.l .L_cd_get_flags_060100F4, r3
    add #-0x4, r15
    mov.l r4, @r15
    jsr @r3
    nop
    mov r0, r4
    mov.l @r15, r0
    tst r4, r0
    bt .L_06010036
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_06010036:
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
