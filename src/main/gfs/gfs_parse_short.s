/* gfs_parse_short: CCE's 0600CC22-0600CC89
 * gfs_parse_folder for a list without names. */
    .global gfs_parse_short
gfs_parse_short:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r5, r14
    mov.l r12, @-r15
    mov r4, r5
    sts.l pr, @-r15
    add #-0x34, r15
    mov.l r4, @r15
    mov r15, r4
    add #0x20, r4
    bsr gfs_reader_init
    mov r6, r13
    mov #0x0, r4
    cmp/gt r4, r13
    bf/s .L_0600CC74
    mov r4, r12
.L_0600CC42:
    mov r15, r5
    add #0x4, r5
    mov r15, r4
    add #0x20, r4
    bsr gfs_reader_record
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600CC58
    bra .L_0600CC7E
    mov r4, r0
.L_0600CC58:
    mov r15, r3
    add #0x4, r3
    mov.b @(8, r3), r0
    tst r0, r0
    bt .L_0600CC74
    mov r15, r5
    add #0x4, r5
    bsr gfs_store_entry
    mov r14, r4
    add #0xC, r14
    add #-0x1, r13
    cmp/pl r13
    bt/s .L_0600CC42
    add #0x1, r12
.L_0600CC74:
    add #-0xC, r14
    mov.b @(11, r14), r0
    or #0x1, r0
    mov.b r0, @(11, r14)
    mov r12, r0
.L_0600CC7E:
    add #0x34, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
