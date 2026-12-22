/* FUN_06032E14: CCE's 06032E14-06032E43 */
    .global FUN_06032E14
FUN_06032E14:
    mov.w r5, @r4
    mov r6, r0
    mov.w r0, @(2, r4)
    mov r5, r7
    add #0x1F, r7
    mov r7, r0
    mov.w r0, @(4, r4)
    mov r6, r0
    mov.w r0, @(6, r4)
    mov r7, r0
    mov.w r0, @(8, r4)
    mov r6, r7
    add #0x17, r7
    mov r7, r0
    mov.w r0, @(10, r4)
    mov r5, r0
    mov.w r0, @(12, r4)
    mov r7, r0
    rts
    mov.w r0, @(14, r4)
.L_wpool_06032E3C:
    .2byte 0x0089
.L_wpool_06032E3E:
    .2byte 0xFFFF
    .balign 4
.L_pool_06032E40:
    .4byte 0x06052146
