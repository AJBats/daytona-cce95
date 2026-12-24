/* cd_wait_any_flag: CCE's 0600A1AC-0600A1DB
 * Waits for one of the flags r4, with a limit. */
    .global cd_wait_any_flag
cd_wait_any_flag:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pool_0600A21C, r1
    mov r14, r7
    mov.l r12, @-r15
    mov #-0x3, r12
    mov.l r11, @-r15
    mov.l .L_pool_0600A218, r11
.L_0600A1BC:
    mov.w @r11, r6
    mov r4, r3
    extu.w r6, r6
    tst r6, r3
    bt .L_0600A1CC
    mov r14, r12
    bra .L_0600A1D2
    mov.l r6, @r5
.L_0600A1CC:
    add #0x1, r7
    cmp/ge r1, r7
    bf .L_0600A1BC
.L_0600A1D2:
    mov r12, r0
    mov.l @r15+, r11
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
