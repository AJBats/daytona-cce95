/* cd_init: CCE's 06009DC6-06009E2F
 * CD block command 04: sets the CD block up. */
    .global cd_init
cd_init:
    mov #0x0, r3
    mov.l r14, @-r15
    mov r4, r0
    mov.l r13, @-r15
    mov r3, r2
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r3, @r14
    mov.l r3, @(4, r14)
    mov #0x4, r3
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov r5, r0
    mov.w r0, @(2, r14)
    mov r6, r0
    mov.b r0, @(6, r14)
    mov r7, r0
    mov.b r0, @(7, r14)
    mov.w .L_wpool_06009E50, r0
    and r4, r0
    cmp/eq #0x1, r0
    bf .L_06009E1A
    mov.w .L_wpool_06009E52, r4
    mov.l .L_wait_loops_06009E60, r2
    jsr @r2
    nop
    mov.l .L_cd_note_flags_06009E64, r3
    jsr @r3
    mov #0x41, r4
    mov r14, r5
    mov.l .L_cd_command_status_06009E68, r2
    jsr @r2
    mov #0x40, r4
    mov r0, r13
    tst r13, r13
    bf .L_06009E24
    mov.l .L_cd_reset_flags_06009E6C, r3
    jsr @r3
    nop
    bra .L_06009E24
    nop
.L_06009E1A:
    mov r14, r5
    mov.l .L_cd_command_status_06009E68, r3
    jsr @r3
    mov #0x0, r4
    mov r0, r13
.L_06009E24:
    mov r13, r0
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
