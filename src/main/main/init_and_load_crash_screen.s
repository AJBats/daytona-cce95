/* init_and_load_crash_screen: ours, where CCE had 06005950-060059D3, a file load nothing calls
 * init_all, then loads our crash screen (CRASH.BIN) and starts it, if the file is there. */
    .global init_and_load_crash_screen
    /* == Ultimate: crash == */
init_and_load_crash_screen:
    sts.l pr, @-r15
    bsr init_all  /* CCE's init */
    nop
    mova crash_bin_name, r0
    mov r0, r4
    mov.l .L_pool_060059B0, r5
    mov.l .L_load_file_060059B8, r0
    jsr @r0
    nop
    mov.l .L_pool_060059B4, r1
    mov.l @r1, r2
    mov.l .L_pool_060059BC, r3
    cmp/eq r3, r2
    bf .L_060059A2
    mov.l .L_crash_screen_060059C0, r2
    mov.w .L_wpool_060059A8, r3
.L_06005970:
    mov.l @r1, r0
    mov #0x0, r4
    mov.l r4, @r1  /* the scratch zero again behind the copy */
    add #0x4, r1
    mov.l r0, @r2
    dt r3
    bf/s .L_06005970
    add #0x4, r2
    mov.w .L_wpool_060059AA, r3  /* the rest of the sector the load may have written */
.L_06005982:
    mov.l r4, @r1
    dt r3
    bf/s .L_06005982
    add #0x4, r1
    mov.l .L_crash_screen_060059C0, r2
    mov.l .L_pool_060059C4, r1
    or r1, r2
    mov.w .L_wpool_060059AC, r3
.L_06005992:
    mov.l r4, @r2  /* associative purge of the blob's lines */
    dt r3
    bf/s .L_06005992
    add #0x10, r2
    mov.l .L_crash_screen_060059C0, r1
    mov.l @(4, r1), r0  /* crash_init, from the blob's header */
    jsr @r0
    nop
.L_060059A2:
    lds.l @r15+, pr
    rts
    nop
.L_wpool_060059A8:
    .2byte 0x01EA  /* CRASH_AT to 060191A8 */
.L_wpool_060059AA:
    .2byte 0x0016  /* to the end of the sector at 00200800 */
.L_wpool_060059AC:
    .2byte 0x007B  /* 16-byte lines, CRASH_AT to 060191A8 and beyond */
    .2byte 0x0009
    .balign 4
.L_pool_060059B0:
    .4byte CRASH_FILE
.L_pool_060059B4:
    .4byte CRASH_FILE_THROUGH
.L_load_file_060059B8:
    .4byte load_file
.L_pool_060059BC:
    .4byte 0x43525348  /* 'CRSH' */
.L_crash_screen_060059C0:
    .4byte crash_screen
.L_pool_060059C4:
    .4byte 0x40000000
    .balign 4
crash_bin_name:
    .asciz "CRASH.BIN"
    .balign 4
