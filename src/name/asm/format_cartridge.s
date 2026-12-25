/* format_cartridge: CCE's 0602A38C-0602A3E3
 * The same code as the backup program's format_cartridge.
 * Nothing in the program leads here. */
    .global format_cartridge
format_cartridge:
    mov.l r14, @-r15
    mov #0x1, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602A41C, r13
.L_0602A396:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_0602A396
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_0602A420, r3
    mov.b r2, @r3
.L_0602A3A8:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602A3A8
    mov.l .L_backup_format_0602A424, r3
    jsr @r3
    mov #0x1, r4
    mov r0, r5
.L_0602A3B8:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_0602A3B8
    mov #0x19, r3
    mov.l .L_pool_0602A420, r2
    mov.b r14, @r13
    mov.b r3, @r2
.L_0602A3CA:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602A3CA
    mov r5, r0
    mov.l .L_DAT_0603C85F_0602A410, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
