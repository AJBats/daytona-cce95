/* FUN_0602D0A0: CCE's 0602D0A0-0602D0C3
 * Nothing in the program leads here. */
    .global FUN_0602D0A0
FUN_0602D0A0:
    mov.l .L_unused_records_0602D0C0, r2
    mov #0x0, r5
    mov r15, r4
    mov r15, r3
    shll r4
    add r3, r4
    shll2 r4
    exts.b r4, r4
    add r2, r4
    mov r5, r0
    mov.w r5, @r4
    mov.w r0, @(4, r4)
    mov.w r0, @(2, r4)
    rts
    mov.w r0, @(6, r4)
    .2byte 0xFFFF
    .balign 4
.L_unused_records_0602D0C0:
    .4byte unused_records
