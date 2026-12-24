/* cd_check_disc: CCE's 06009866-060098BD
 * r0 = 0 if there is a disc to read. */
    .global cd_check_disc
cd_check_disc:
    sts.l pr, @-r15
    mov.l .L_cd_get_status_06009914, r3
    add #-0xC, r15
    mov r15, r4
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_06009880
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_06009880:
    mov r15, r0
    mov #0xF, r4
    mov.b @r0, r0
    extu.b r0, r0
    and r0, r4
    mov r4, r0
    cmp/eq #0x6, r0
    bt .L_0600989C
    cmp/eq #0x7, r0
    bt .L_0600989C
    cmp/eq #0xA, r0
    bt .L_0600989C
    bra .L_060098A4
    nop
.L_0600989C:
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060098A4:
    bsr cd_flag_set
    mov #0x20, r4
    tst r0, r0
    bt .L_060098B4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060098B4:
    mov #0x0, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
