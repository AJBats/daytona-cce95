/* FUN_0602B0E2: CCE's 0602B0E2-0602B0F5
 * Nothing in the program leads here. */
    .global FUN_0602B0E2
FUN_0602B0E2:
    mov #0x0, r5
    mov.l .L_write_save_file_0602B210, r3
    sts.l pr, @-r15
    mov.l .L_DAT_0603A944_0602B208, r7
    mov.l .L_DAT_0603C880_0602B20C, r6
    jsr @r3
    mov #0x1, r4
    lds.l @r15+, pr
    rts
    nop
