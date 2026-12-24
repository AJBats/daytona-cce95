/* cd_command_now: CCE's 0600A0F2-0600A1AB
 * cd_command's work. */
    .global cd_command_now
cd_command_now:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov r4, r12
    mov.l .L_cd_flags_seen_0600A134, r14
    add #-0xC, r15
    mov.l .L_pool_0600A130, r1
    mov.l r5, @(8, r15)
    mov.l r6, @r15
    mov.w @r1, r3
    mov.w @r14, r2
    or r3, r2
    mov.w r2, @r14
    mov.w @r14, r4
    extu.w r4, r4
    mov r4, r3
    and r12, r3
    cmp/eq r12, r3
    bt .L_0600A11E
    bra .L_0600A1A0
    mov #-0x1, r0
.L_0600A11E:
    mov #0x1, r13
    tst r13, r4
    bf .L_0600A14C
    bra .L_0600A1A0
    mov #-0x2, r0
.L_wpool_0600A128:
    .2byte 0x0BE1
.L_wpool_0600A12A:
    .2byte 0xFF0F
    .balign 4
.L_pool_0600A12C:
    .4byte 0x25818000
.L_pool_0600A130:
    .4byte 0x25890008
.L_cd_flags_seen_0600A134:
    .4byte cd_flags_seen
.L_pool_0600A138:
    .4byte 0x2589000C
.L_pool_0600A13C:
    .4byte 0x25810028
.L_cd_wait_data_0600A140:
    .4byte cd_wait_data
.L_pool_0600A144:
    .4byte 0x25898000
.L_cd_end_data_0600A148:
    .4byte cd_end_data
.L_0600A14C:
    mov r12, r4
    or r13, r4
    bsr cd_write_flags
    not r4, r4
    mov.l .L_pool_0600A214, r3
    mov.w @r14, r2
    and r3, r2
    mov.w r2, @r14
    mov.l @(8, r15), r4
    bsr cd_write_command
    nop
    mov r15, r5
    add #0x4, r5
    bsr cd_wait_any_flag
    mov r13, r4
    mov r0, r13
    tst r13, r13
    bt .L_0600A174
    bra .L_0600A1A0
    mov r13, r0
.L_0600A174:
    mov.l @r15, r4
    bsr cd_read_answer
    nop
    mov.l @r15, r4
    mov.w .L_wpool_0600A20E, r3
    mov.b @r4, r4
    extu.b r4, r4
    cmp/eq r3, r4
    bf .L_0600A18A
    bra .L_0600A192
    mov #-0x5, r13
.L_0600A18A:
    mov.w .L_wpool_0600A210, r2
    tst r2, r4
    bt .L_0600A192
    mov #-0x6, r13
.L_0600A192:
    tst r13, r13
    bf/s .L_0600A1A0
    mov r13, r0
    mov.w @r14, r3
    not r12, r12
    and r12, r3
    mov.w r3, @r14
.L_0600A1A0:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
