/* gfs_go_folder: CCE's 0600CBBA-0600CC21
 * Sends the CD block to folder r4 and waits. */
    .global gfs_go_folder
gfs_go_folder:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_cdr_set_limit_0600CCD4, r3
    add #-0x8, r15
    mov.l r4, @(4, r15)
    mov.l .L_pool_0600CCD0, r4
    jsr @r3
    nop
    mov.l .L_cdr_ask_folder_0600CCD8, r13
    mov.l .L_cdr_step_0600CCDC, r14
.L_0600CBD0:
    mov.l @(4, r15), r4
    mov r15, r6
    jsr @r13
    mov #0x17, r5
    cmp/eq #-0x5, r0
    bf/s .L_0600CBE2
    mov r0, r4
    bra .L_0600CC18
    mov #-0x7, r0
.L_0600CBE2:
    jsr @r14
    nop
    cmp/eq #-0xC, r0
    bf/s .L_0600CBF0
    mov r0, r4
    bra .L_0600CC18
    mov #-0x16, r0
.L_0600CBF0:
    mov r4, r0
    cmp/eq #-0x10, r0
    bf .L_0600CBFA
    bra .L_0600CC18
    mov #-0x19, r0
.L_0600CBFA:
    tst r4, r4
    bf .L_0600CBD0
    mov.l .L_cdr_wait_0600CCE0, r3
    jsr @r3
    nop
    cmp/eq #-0x10, r0
    bf/s .L_0600CC0E
    mov r0, r4
    bra .L_0600CC18
    mov #-0x19, r0
.L_0600CC0E:
    tst r4, r4
    bt .L_0600CC16
    bra .L_0600CC18
    mov #-0x1, r0
.L_0600CC16:
    mov.l @r15, r0
.L_0600CC18:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
