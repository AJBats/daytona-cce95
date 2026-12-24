/* cdr_subcode_ready: CCE's 06010100-0601011B
 * r0 = 1 if a sector's subcode is ready (HIRQ 0400h). */
    .global cdr_subcode_ready
cdr_subcode_ready:
    sts.l pr, @-r15
    mov.l .L_cd_get_flags_060101A0, r3
    jsr @r3
    nop
    mov.w .L_wpool_06010198, r2
    tst r2, r0
    bt .L_06010114
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_06010114:
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
