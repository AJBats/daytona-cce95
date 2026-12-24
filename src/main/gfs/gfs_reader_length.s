/* gfs_reader_length: CCE's 0600CF1E-0600CF9D
 * Takes a record's length byte, going to the next sector where one is 0. */
    .global gfs_reader_length
gfs_reader_length:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    sts.l pr, @-r15
    bsr gfs_reader_byte
    mov r5, r13
    extu.b r0, r4
    mov.l @r13, r0
    tst r0, r0
    bt .L_0600CF36
    bra .L_0600CF96
    mov #0x0, r0
.L_0600CF36:
    tst r4, r4
    bt .L_0600CF3E
    bra .L_0600CF96
    mov r4, r0
.L_0600CF3E:
    mov.l @(12, r14), r3
    add #0x1, r3
    mov r3, r1
    mov.l r3, @(12, r14)
    mov.l @(16, r14), r2
    cmp/ge r2, r1
    bf .L_0600CF58
    bra .L_0600CF96
    mov r4, r0
    .balign 4
.L_move_bytes_0600CF50:
    .4byte move_bytes
.L_gfs_read_0600CF54:
    .4byte gfs_read
.L_0600CF58:
    mov.w .L_wpool_0600D036, r7
    mov #0x1, r5
    mov.l .L_gfs_read_0600D03C, r2
    mov.l @(4, r14), r6
    jsr @r2
    mov.l @r14, r4
    mov.w .L_wpool_0600D036, r3
    mov r0, r4
    cmp/eq r3, r4
    bt .L_0600CF7E
    cmp/pl r4
    bf/s .L_0600CF78
    mov #0x0, r0
    mov #-0x1, r2
    bra .L_0600CF7A
    mov.l r2, @r13
.L_0600CF78:
    mov.l r4, @r13
.L_0600CF7A:
    bra .L_0600CF96
    nop
.L_0600CF7E:
    mov #0x0, r3
    mov.l r3, @(8, r14)
    mov r13, r5
    bsr gfs_reader_byte
    mov r14, r4
    extu.b r0, r4
    mov.l @r13, r0
    tst r0, r0
    bt .L_0600CF94
    bra .L_0600CF96
    mov #0x0, r0
.L_0600CF94:
    mov r4, r0
.L_0600CF96:
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
