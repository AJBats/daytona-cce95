/* unused_time_split: CCE's 0602C6EE-0602C763
 * Splits r4 hundredths into minutes, seconds and hundredths at r5. Nothing calls it. */
    .global unused_time_split
unused_time_split:
    mov r4, r1
    mov.l .L_pool_0602C75C, r3
    sts.l pr, @-r15
    mov.w .L_wpool_0602C726, r6
    jsr @r3
    mov r6, r0
    mov.b r0, @r5
    mov.l .L_pool_0602C760, r2
    mov r6, r0
    jsr @r2
    mov r4, r1
    mov.l .L_pool_0602C75C, r3
    mov r0, r4
    mov #0x64, r6
    mov r0, r1
    jsr @r3
    mov r6, r0
    mov.b r0, @(1, r5)
    mov r4, r1
    mov.l .L_pool_0602C760, r2
    jsr @r2
    mov r6, r0
    mov.b r0, @(3, r5)
    lds.l @r15+, pr
    mov #0x0, r0
    rts
    mov.b r0, @(2, r5)
.L_wpool_0602C724:
    .2byte 0x008C
.L_wpool_0602C726:
    .2byte 0x1770
    .balign 4
.L_PLAYER_RECORDS_0602C728:
    .4byte PLAYER_RECORDS
.L_RACE_LAPS_0602C72C:
    .4byte RACE_LAPS
.L_pool_0602C730:
    .4byte SHARED_LINK_PLAYER
.L_pool_0602C734:
    .4byte TIME_DIFFERENCE_AHEAD
.L_CURRENT_PLAYER_0602C738:
    .4byte CURRENT_PLAYER
.L_pool_0602C73C:
    .4byte SECTION_SOUND
.L_pool_0602C740:
    .4byte TIME_DIFFERENCE
.L_pool_0602C744:
    .4byte PIT_CLOCK_STOPS
.L_time_difference_task_0602C748:
    .4byte time_difference_task
.L_pool_0602C74C:
    .4byte main_task_add
.L_pool_0602C750:
    .4byte TIME_DIFFERENCE_TASK
.L_time_difference_task_setup_0602C754:
    .4byte time_difference_task_setup
.L_pool_0602C758:
    .4byte TIME_DIFFERENCE_TASK_ON
.L_pool_0602C75C:
    .4byte main_divide_unsigned
.L_pool_0602C760:
    .4byte main_modulo_unsigned
