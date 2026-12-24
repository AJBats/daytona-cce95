/* cd_get_sector_count: CCE's 0601069A-060106DD
 * CD block command 51: how many sectors a buffer part holds. */
    .global cd_get_sector_count
cd_get_sector_count:
    mov #0x51, r3
    mov.l r14, @-r15
    mov r4, r0
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov r15, r14
    mov.l r5, @r15
    mov r15, r12
    add #0xC, r14
    add #0x4, r12
    mov.l r13, @r14
    mov r14, r5
    mov.l r13, @(4, r14)
    mov r12, r6
    mov.b r3, @r14
    mov.b r0, @(4, r14)
    mov.l .L_cd_command_answer_06010840, r3
    jsr @r3
    mov r13, r4
    mov r0, r4
    mov.l @r15, r2
    mov.w @(6, r12), r0
    extu.w r0, r0
    mov.l r0, @r2
    mov r4, r0
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
