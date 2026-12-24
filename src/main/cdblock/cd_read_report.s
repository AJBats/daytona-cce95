/* cd_read_report: CCE's 06009C5C-06009CDD
 * Reads the four answer registers until two readings agree. */
    .global cd_read_report
cd_read_report:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r11
    mov.l .L_cd_read_answer_06009D38, r14
    mov r4, r10
    mov.l r9, @-r15
    mov r11, r13
    mov.l r8, @-r15
    mov #-0x3, r9
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r12
.L_06009C7A:
    stc sr, r0
    mov.w .L_wpool_06009D28, r3
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov r0, r8
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    jsr @r14
    mov r10, r4
    jsr @r14
    mov r12, r4
    mov r8, r0
    mov.w .L_wpool_06009D28, r3
    stc sr, r2
    and #0xF, r0
    shll2 r0
    shll2 r0
    and r3, r2
    or r2, r0
    ldc r0, sr
    mov r10, r5
    mov r12, r4
    mov.l @r5, r3
    mov.l @r4, r2
    cmp/eq r2, r3
    bf .L_06009CC0
    mov.l @(4, r4), r0
    mov.l @(4, r5), r1
    cmp/eq r0, r1
    bf .L_06009CC0
    bra .L_06009CC8
    mov r11, r9
.L_06009CC0:
    add #0x1, r13
    mov #0x64, r3
    cmp/ge r3, r13
    bf .L_06009C7A
.L_06009CC8:
    mov r9, r0
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
