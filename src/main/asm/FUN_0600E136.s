/* FUN_0600E136: CCE's 0600E136-0600E18D */
    .global FUN_0600E136
FUN_0600E136:
    sts.l pr, @-r15
    mov.b @(12, r4), r0
    tst r0, r0
    bf .L_0600E164
    lds.l @r15+, pr
    rts
    mov r5, r0
.L_wpool_0600E144:
    .2byte 0x00FF
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600E9B2_0600E148:
    .4byte FUN_0600E9B2
.L_FUN_0600EF06_0600E14C:
    .4byte FUN_0600EF06
.L_FUN_0600E68C_0600E150:
    .4byte FUN_0600E68C
.L_FUN_0600E6E4_0600E154:
    .4byte FUN_0600E6E4
.L_FUN_0600E98A_0600E158:
    .4byte FUN_0600E98A
.L_FUN_0600E93C_0600E15C:
    .4byte FUN_0600E93C
.L_FUN_0600E9BE_0600E160:
    .4byte FUN_0600E9BE
.L_0600E164:
    mov.b @(12, r4), r0
    mov r5, r1
    mov.l .L_FUN_06008E60_0600E25C, r3
    extu.b r0, r6
    jsr @r3
    mov r6, r0
    mov.l .L_FUN_060096B4_0600E260, r2
    mov r0, r3
    mov.b @(13, r4), r0
    mov r5, r1
    extu.b r0, r0
    add r6, r0
    mul.l r0, r3
    sts macl, r0
    mov r0, r3
    jsr @r2
    mov r6, r0
    add r3, r0
    lds.l @r15+, pr
    rts
    nop
