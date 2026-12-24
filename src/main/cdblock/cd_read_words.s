/* cd_read_words: CCE's 0600A062-0600A0B9
 * Waits for the data and reads r4 words of it to r5. */
    .global cd_read_words
cd_read_words:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    mov.l .L_cd_wait_data_0600A140, r3
    add #-0x8, r15
    mov.l r5, @(4, r15)
    jsr @r3
    mov #0x0, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600A082
    mov r4, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A082:
    mov #0x0, r7
    mov.l .L_pool_0600A144, r6
    cmp/ge r14, r7
    mov.l @(4, r15), r4
    bt/s .L_0600A09A
    mov r7, r5
.L_0600A08E:
    add #0x1, r5
    mov.w @r6, r2
    cmp/ge r14, r5
    mov.w r2, @r4
    bf/s .L_0600A08E
    add #0x2, r4
.L_0600A09A:
    mov r15, r4
    mov.l .L_cd_end_data_0600A148, r2
    jsr @r2
    nop
    mov r0, r4
    tst r4, r4
    bf .L_0600A0B0
    mov.l @r15, r3
    cmp/eq r3, r14
    bt .L_0600A0B0
    mov #-0x7, r4
.L_0600A0B0:
    mov r4, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
