/* drive_check_state: CCE's 0600E28E-0600E347
 * What the drive's state means for the file at work. */
    .global drive_check_state
drive_check_state:
    mov r4, r3
    mov.l r14, @-r15
    mov r5, r0
    mov.l r13, @-r15
    add #0x1C, r3
    sts.l pr, @-r15
    mov r4, r13
    add #-0x4, r15
    cmp/eq #0x0, r0
    mov.l r3, @r15
    bt/s .L_0600E2C8
    mov r6, r14
    cmp/eq #0x1, r0
    bt .L_0600E2FA
    cmp/eq #0x2, r0
    bt .L_0600E2BE
    cmp/eq #0x3, r0
    bt .L_0600E2DA
    cmp/eq #0x4, r0
    bt .L_0600E2E2
    cmp/eq #0x6, r0
    bt .L_0600E2EA
    bra .L_0600E2F2
    nop
.L_0600E2BE:
    mov #0x50, r0
    mov.l @(r0, r13), r3
    mov.l r3, @r14
    bra .L_0600E32C
    mov #0x0, r0
.L_0600E2C8:
    mov.l .L_cdr_buffer_free_0600E33C, r2
    jsr @r2
    nop
    tst r0, r0
    bf .L_0600E2FA
    mov #0x3, r3
    mov.l r3, @r14
    bra .L_0600E32C
    mov #0x0, r0
.L_0600E2DA:
    mov #0x5, r1
    mov.l r1, @r14
    bra .L_0600E32C
    mov #0x0, r0
.L_0600E2E2:
    mov #0x6, r3
    mov.l r3, @r14
    bra .L_0600E32C
    mov #0x0, r0
.L_0600E2EA:
    mov #0x9, r2
    mov.l r2, @r14
    bra .L_0600E32C
    mov #0x0, r0
.L_0600E2F2:
    mov #0x8, r3
    mov.l r3, @r14
    bra .L_0600E32C
    mov #0x0, r0
.L_0600E2FA:
    mov #0x4C, r0
    mov.l @(r0, r13), r0
    cmp/eq #0x1, r0
    bt .L_0600E326
    mov #0x50, r0
    mov.l @(r0, r13), r1
    tst r1, r1
    bf .L_0600E326
    mov.l @r15, r4
    mov.l .L_drive_empty_buffer_0600E340, r3
    jsr @r3
    nop
    mov #0x0, r5
    mov.l .L_gfs_memory_0600E344, r4
    mov #0x58, r0
    mov.l r5, @(r0, r13)
    add #0x58, r0
    mov.l @r4, r3
    mov r3, r2
    mov.l r5, @(r0, r2)
    add #-0x4, r0
    mov.l r5, @(r0, r3)
.L_0600E326:
    mov #0x1, r4
    mov.l r4, @r14
    mov r4, r0
.L_0600E32C:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600E336:
    .2byte 0x0914
.L_wpool_0600E338:
    .2byte 0x0800
    .2byte 0xFFFF
    .balign 4
.L_cdr_buffer_free_0600E33C:
    .4byte cdr_buffer_free
.L_drive_empty_buffer_0600E340:
    .4byte drive_empty_buffer
.L_gfs_memory_0600E344:
    .4byte gfs_memory
