/* cd_get_toc: CCE's 06009D40-06009D83
 * CD block command 02: the disc's table of contents, to r4. */
    .global cd_get_toc
cd_get_toc:
    mov.l r14, @-r15
    mov #0x2, r3
    mov.l .L_cd_command_answer_06009E54, r2
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov #0x0, r13
    add #-0x14, r15
    mov r15, r5
    mov.l r4, @r15
    mov r15, r14
    add #0xC, r5
    add #0x4, r14
    mov.l r13, @r5
    mov r14, r6
    mov.l r13, @(4, r5)
    mov.b r3, @r5
    jsr @r2
    mov r13, r4
    mov r0, r4
    tst r4, r4
    bt .L_06009D6E
    bra .L_06009D7A
    mov r4, r0
.L_06009D6E:
    mov.l .L_pool_06009E58, r3
    mov.l @r14, r4
    mov.l @r15, r5
    mov.l .L_cd_read_words_06009E5C, r2
    jsr @r2
    and r3, r4
.L_06009D7A:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
