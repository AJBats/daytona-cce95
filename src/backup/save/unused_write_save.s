/* unused_write_save: CCE's 06029896-060298D1
 * Packs the save and writes it to the console's memory or, if that is not where the save is, the
 * other device. */
    .global unused_write_save
unused_write_save:
    mov.l r14, @-r15
    sts.l pr, @-r15
    bsr pack_save
    mov #0x1, r14
    mov.l .L_pool_06029A18, r2
    mov.l .L_DAT_060353B4_06029A1C, r7
    mov.b @r2, r4
    mov.l .L_save_buffer_06029A20, r6
    extu.b r4, r4
    mov r4, r3
    tst r14, r3
    bt .L_060298BA
    mov #0x0, r5
    mov.l .L_write_save_file_06029A24, r3
    jsr @r3
    mov #0x1, r4
    bra .L_060298CA
    mov r14, r4
.L_060298BA:
    mov #0x4, r1
    tst r1, r4
    bt .L_060298C8
    mov.l .L_write_save_file_06029A24, r3
    mov #0x0, r5
    jsr @r3
    mov r5, r4
.L_060298C8:
    mov r14, r4
.L_060298CA:
    mov r4, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
