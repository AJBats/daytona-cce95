/* copy_lap_times: CCE's 0602895C-06028997
 * Copies both players' lap times (002FC008) to lap_times. */
    .global copy_lap_times
copy_lap_times:
    mov.l r14, @-r15
    mov #0x0, r4
    mov.l .L_pool_06028A34, r7
    mov r4, r6
    mov.l .L_lap_times_06028A2C, r14
    mov.l r13, @-r15
    mov.l .L_pool_06028A30, r13
    bra .L_0602898A
    mov r4, r5
.L_0602896E:
    mov r5, r4
    mov r14, r2
    add r5, r2
    mov r5, r0
    add #0x1, r6
    mov.l @(r0, r13), r3
    add #0x4, r5
    mov.l r3, @r2
    mov r14, r2
    add r4, r2
    mov r13, r3
    add r4, r3
    mov.l @(60, r3), r1
    mov.l r1, @(60, r2)
.L_0602898A:
    mov.w @r7, r3
    extu.w r3, r3
    cmp/gt r3, r6
    bf .L_0602896E
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
