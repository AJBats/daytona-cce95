/* unused_cdr_sector_info: CCE's 0600F24E-0600F28D
 * A sector's address and subheader. */
    .global unused_cdr_sector_info
unused_cdr_sector_info:
    cmp/pz r4
    sts.l pr, @-r15
    bf .L_0600F25A
    mov #0x18, r2
    cmp/ge r2, r4
    bf .L_0600F260
.L_0600F25A:
    lds.l @r15+, pr
    rts
    mov #-0x6, r0
.L_0600F260:
    mov.l .L_cdr_memory_0600F2D0, r3
    mov.l @r3, r0
    mov.b @(r0, r4), r2
    tst r2, r2
    bf .L_0600F270
    lds.l @r15+, pr
    rts
    mov #-0x7, r0
.L_0600F270:
    mov.l .L_cd_get_sector_info_0600F2D4, r3
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600F282
    lds.l @r15+, pr
    rts
    mov #-0xA, r0
.L_0600F282:
    bsr cdr_keep_status
    nop
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
