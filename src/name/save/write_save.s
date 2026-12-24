/* write_save: CCE's 0602B082-0602B0BD
 * Packs the save and writes it to the console's memory or, if that is not where the save is, the
 * other device. */
    .global write_save
write_save:
    mov.l r14, @-r15
    sts.l pr, @-r15
    bsr pack_save
    mov #0x1, r14
    mov.l .L_pool_0602B204, r2
    mov.l .L_DAT_0603A944_0602B208, r7
    mov.b @r2, r4
    mov.l .L_DAT_0603C880_0602B20C, r6
    extu.b r4, r4
    mov r4, r3
    tst r14, r3
    bt .L_0602B0A6
    mov #0x0, r5
    mov.l .L_write_save_file_0602B210, r3
    jsr @r3
    mov #0x1, r4
    bra .L_0602B0B6
    mov r14, r4
.L_0602B0A6:
    mov #0x4, r1
    tst r1, r4
    bt .L_0602B0B4
    mov.l .L_write_save_file_0602B210, r3
    mov #0x0, r5
    jsr @r3
    mov r5, r4
.L_0602B0B4:
    mov r14, r4
.L_0602B0B6:
    mov r4, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
