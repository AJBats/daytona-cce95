/* format_system_memory: CCE's 060358A4-060358FB
 * The same code as the backup program's format_system_memory.
 * Nothing in the program leads here. */
    .global format_system_memory
format_system_memory:
    mov.l r14, @-r15
    mov #0x1, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0603598C, r13
.L_060358AE:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_060358AE
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_06035990, r3
    mov.b r2, @r3
.L_060358C0:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060358C0
    mov.l .L_backup_format_06035994, r3
    jsr @r3
    mov #0x0, r4
    mov r0, r5
.L_060358D0:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_060358D0
    mov #0x19, r3
    mov.l .L_pool_06035990, r2
    mov.b r14, @r13
    mov.b r3, @r2
.L_060358E2:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060358E2
    mov r5, r0
    mov.l .L_DAT_060539B3_06035980, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
