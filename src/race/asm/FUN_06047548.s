/* FUN_06047548: CCE's 06047548-06047587 */
    .global FUN_06047548
FUN_06047548:
    and #0xE, r0
    mov r0, r1
    mova .L_pool_0604757C, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r1
.L_base_0604757C:  /* the table below counts from here */
.L_06047554:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov.l @(0, r13), r4
.L_0604755C:
    mov r1, r2
    mov.l @(0, r11), r3
    rts
    mov.l @(0, r12), r4
.L_06047564:
    mov.l @(0, r11), r2
    mov r2, r3
    rts
    mov.l @(0, r12), r4
.L_0604756C:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r3, r4
.L_06047574:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r1, r4
    .balign 4
.L_pool_0604757C:
    .2byte .L_06047554 - .L_base_0604757C
    .2byte .L_0604755C - .L_base_0604757C
    .2byte .L_06047564 - .L_base_0604757C
    .2byte .L_0604756C - .L_base_0604757C
    .2byte .L_06047574 - .L_base_0604757C
    nop
