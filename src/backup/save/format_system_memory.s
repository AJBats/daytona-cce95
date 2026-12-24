/* format_system_memory: CCE's 06028B48-06028B9F
 * Formats the console's backup memory, the second CPU off meanwhile, and counts the try. */
    .global format_system_memory
format_system_memory:
    mov.l r14, @-r15
    mov #0x1, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06028C30, r13
.L_06028B52:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_06028B52
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_06028C34, r3
    mov.b r2, @r3
.L_06028B64:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_06028B64
    mov.l .L_backup_format_06028C38, r3
    jsr @r3
    mov #0x0, r4
    mov r0, r5
.L_06028B74:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_06028B74
    mov #0x19, r3
    mov.l .L_pool_06028C34, r2
    mov.b r14, @r13
    mov.b r3, @r2
.L_06028B86:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_06028B86
    mov r5, r0
    mov.l .L_tries_06028C24, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
