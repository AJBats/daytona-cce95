/* cdr_step: CCE's 0600F504-0600F5CF
 * A step of everything asked for. r0 = 0 when nothing is left, 1 while there is, below 0 for an
 * error. */
    .global cdr_step
cdr_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_cdr_memory_0600F598, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r13, @r15
    mov.l @r14, r4
    mov.l @(60, r4), r1
    tst r1, r1
    bt/s .L_0600F534
    mov r13, r12
    mov.l @(60, r4), r3
    add #-0x1, r3
    cmp/pl r3
    bt/s .L_0600F534
    mov.l r3, @(60, r4)
    bsr cdr_forget_all
    nop
    bra .L_0600F5C0
    mov #0x3, r0
.L_0600F534:
    mov.l @r14, r4
    bsr cdr_get_status
    add #0x40, r4
    mov.l .L_cd_error_0600F59C, r3
    mov.l @r3, r0
    tst r0, r0
    bt .L_0600F546
    bra .L_0600F5C0
    mov #0x2, r0
.L_0600F546:
    mov.w .L_wpool_0600F590, r4
    bsr cdr_flag_set
    nop
    cmp/eq #0x1, r0
    bf .L_0600F570
    mov.w .L_wpool_0600F592, r4
    mov.l .L_cd_clear_flags_0600F5A0, r2
    jsr @r2
    nop
    mov.l @r14, r3
    mov #0x4C, r0
    mov.l @(r0, r3), r0
    tst r0, r0
    bt .L_0600F570
    mov #0x4C, r0
    mov.l @r14, r2
    mov.l @(r0, r2), r3
    mov r2, r4
    mov #0x50, r0
    jsr @r3
    mov.l @(r0, r4), r4
.L_0600F570:
    mov #0x1E, r10
    mov #0x8, r11
    bra .L_0600F5B2
    mov r13, r14
.L_0600F578:
    bsr cdr_not_asked
    mov r14, r4
    tst r0, r0
    bf .L_0600F5B0
    mov r15, r5
    bsr cdr_do
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600F5A4
    bra .L_0600F5C0
    mov r4, r0
.L_wpool_0600F590:
    .2byte 0x0400
.L_wpool_0600F592:
    .2byte 0xFBFF
    .balign 4
.L_cd_get_buffer_size_0600F594:
    .4byte cd_get_buffer_size
.L_cdr_memory_0600F598:
    .4byte cdr_memory
.L_cd_error_0600F59C:
    .4byte cd_error
.L_cd_clear_flags_0600F5A0:
    .4byte cd_clear_flags
.L_0600F5A4:
    mov.l @r15, r2
    cmp/gt r10, r2
    bf/s .L_0600F5B0
    add r4, r12
    bra .L_0600F5C0
    mov #0x1, r0
.L_0600F5B0:
    add #0x1, r14
.L_0600F5B2:
    cmp/ge r11, r14
    bf .L_0600F578
    cmp/pl r12
    bf .L_0600F5BE
    bra .L_0600F5C0
    mov #0x1, r0
.L_0600F5BE:
    mov #0x0, r0
.L_0600F5C0:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
