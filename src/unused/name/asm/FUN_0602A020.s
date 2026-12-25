/* FUN_0602A020: CCE's 0602A020-0602A0F3
 * Nothing in the program leads here. */
    .global FUN_0602A020
FUN_0602A020:
    mov.l r14, @-r15
    mov #0x0, r7
    mov.l .L_pool_0602A0BC, r3
    mov #0x9, r1
    mov.w .L_wpool_0602A0BA, r5
    mov #0x3, r0
    mov.l .L_pool_0602A0D4, r6
    sts.l pr, @-r15
    mov.b r7, @r3
    mov r6, r4
    mov.l .L_pool_0602A0C0, r2
    add #0x20, r6
    mov.l .L_pool_0602A0C8, r3
    cmp/hs r6, r4
    mov.b r1, @r2
    mov #0x1, r2
    mov.l .L_pool_0602A0D0, r14
    mov.l .L_pool_0602A0C4, r1
    mov.b r0, @r1
    mov.b r2, @r3
    mov.l .L_pool_0602A0CC, r0
    mov r7, r2
    mov.b r7, @r0
    bt/s .L_0602A076
    mov.l r7, @r14
.L_0602A052:
    mov r4, r0
    mov.l r5, @r4
    add #0x64, r5
    mov.l @r0, r3
    add #0x4, r4
    mov.l @r14, r2
    mov r4, r0
    add r3, r2
    mov.l r2, @r14
    mov.l r5, @r4
    add #0x4, r4
    mov.l @r0, r3
    cmp/hs r6, r4
    mov.l @r14, r2
    add r3, r2
    mov.l r2, @r14
    bf/s .L_0602A052
    add #0x64, r5
.L_0602A076:
    mov r7, r6
    mov.l .L_pool_0602A0D4, r14
    mov #0x5, r4
    mov r7, r5
    add r7, r14
    mov.l .L_pool_0602A0D8, r7
.L_0602A082:
    mov r7, r2
    mov.l @r14, r1
    add #0x8, r2
    mov.l .L_pool_0602A0DC, r3
    add r5, r2
    jsr @r3
    mov r4, r0
    mov.l r0, @r2
    add #0x1, r6
    cmp/ge r4, r6
    bf/s .L_0602A082
    add #0x4, r5
    mov.l .L_pool_0602A0D0, r3
    mov.l .L_pool_0602A0E0, r1
    mov.l @r3, r2
    mov.l .L_pool_0602A0E4, r0
    mov #0x4, r3
    mov.l r2, @r1
    mov #0x3, r2
    mov.l .L_unused_set_default_records_0602A0EC, r1
    mov.w r3, @r0
    mov.l .L_pool_0602A0E8, r3
    jsr @r1
    mov.w r2, @r3
    lds.l @r15+, pr
    mov.l .L_unused_load_records_0602A0F0, r3
    jmp @r3
    mov.l @r15+, r14
.L_wpool_0602A0BA:
    .2byte 0x0AF0
    .balign 4
.L_pool_0602A0BC:
    .4byte SHARED_MODE
.L_pool_0602A0C0:
    .4byte SHARED_CAR_1
.L_pool_0602A0C4:
    .4byte SHARED_COURSE
.L_pool_0602A0C8:
    .4byte SHARED_TIME_ATTACK_TYPE
.L_pool_0602A0CC:
    .4byte main_is_replay
.L_pool_0602A0D0:
    .4byte SHARED_RACE_TIME
.L_pool_0602A0D4:
    .4byte SHARED_LAP_TIMES
.L_pool_0602A0D8:
    .4byte SHARED_NEW_LAP
.L_pool_0602A0DC:
    .4byte main_divide_unsigned
.L_pool_0602A0E0:
    .4byte SHARED_NEW_RECORD + 0x8
.L_pool_0602A0E4:
    .4byte SHARED_LAPS_DONE
.L_pool_0602A0E8:
    .4byte SHARED_RACE_LAPS
.L_unused_set_default_records_0602A0EC:
    .4byte unused_set_default_records
.L_unused_load_records_0602A0F0:
    .4byte unused_load_records
