/* cd_get_size: CCE's 0601070C-0601073F
 * CD block command 53: takes that size. */
    .global cd_get_size
cd_get_size:
    mov.l r14, @-r15
    mov #0x0, r5
    sts.l pr, @-r15
    mov #0x53, r3
    add #-0x14, r15
    mov r15, r14
    mov.l r4, @r15
    add #0x4, r14
    mov r15, r4
    add #0xC, r4
    mov.l r5, @r4
    mov.l r5, @(4, r4)
    mov.b r3, @r4
    bsr cd_command_if_ready
    mov r14, r5
    mov r0, r4
    mov.l @r15, r3
    mov r4, r0
    mov.l .L_pool_06010848, r2
    mov.l @r14, r1
    and r2, r1
    mov.l r1, @r3
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
