/* FUN_0603668C: CCE's 0603668C-060366B1
 * Nothing in the program leads here. */
    .global FUN_0603668C
FUN_0603668C:
    mov.l .L_pool_0603678C, r5
    mov #0x1, r4
.L_06036690:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_06036690
    mov #0x1A, r2
    mov.l .L_pool_06036790, r3
    mov.b r4, @r5
    mov.b r2, @r3
.L_060366A2:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_060366A2
    mov.l .L_daytona96_1_text_0603679C, r5
    mov.l .L_backup_delete_06036798, r3
    jmp @r3
    mov #0x1, r4
