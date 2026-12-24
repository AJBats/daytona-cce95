/* cd_copy_status: CCE's 0600CA38-0600CA6F
 * Copies cd_status to r4, interrupts masked. */
    .global cd_copy_status
cd_copy_status:
    sts.l pr, @-r15
    stc sr, r0
    mov.w .L_wpool_0600CAA6, r3
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov r0, r5
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov r4, r1
    mov.l .L_cd_status_0600CAAC, r2
    mov.l .L_copy_struct_0600CAB0, r3
    jsr @r3
    mov #0xC, r0
    mov.w .L_wpool_0600CAA6, r3
    mov r5, r0
    and #0xF, r0
    shll2 r0
    shll2 r0
    stc sr, r1
    and r3, r1
    or r1, r0
    ldc r0, sr
    lds.l @r15+, pr
    rts
    mov #0x0, r0
