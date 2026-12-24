/* start_task: CCE's 06031C40-06031C63
 * Adds the task r4 to the main program's list and clears its record's step. r0 = the record + 10h. */
    .global start_task
start_task:
    sts.l pr, @-r15
    mov.l .L_pool_06031C60, r3
    jsr @r3
    nop
    mov r0, r5
    mov r0, r4
    add #0x10, r4
    mov #0x0, r6
    mov.w r6, @r4
    mov r6, r0
    mov.b r0, @(3, r4)
    mov.b r0, @(2, r4)
    mov.l r5, @(4, r4)
    lds.l @r15+, pr
    rts
    mov r4, r0
    .balign 4
.L_pool_06031C60:
    .4byte main_task_add
