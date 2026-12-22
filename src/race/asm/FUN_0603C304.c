/* FUN_0603C304  0x0603C304-0x0603C337  (generated naked asm shim) */
int FUN_0603C304(void) asm {
        /* == Ultimate: ground_pitch == */
        /* In: r4 = rear - front wheels, r8/r9 = rear probe records (height at +12), */
        /* r14 = car, car +0x04 = new ride height. Tail-calls the atan (06047E0C) */
        /* with r4 = drop and r5 = baseline, as the original call did. */
    ground_pitch_pitch:
        sts.l pr, @-r15
        mov.l r4, @-r15
        mov.w @(14, r14), r0  /* heading */
        mov.w .L_wpool_ground_pitch_forward, r4
        add r0, r4
        mov.l r4, @-r15
        mov.l .L_pool_ground_pitch_sin, r0
        jsr @r0
        nop
        mov.l .L_pool_ground_pitch_reach, r4
        mov.l .L_pool_ground_pitch_mul, r1
        jsr @r1
        mov r0, r5
        mov.l @(8, r14), r5
        add r0, r5  /* z ahead */
        mov.l @r15, r4
        mov.l r5, @r15
        mov.l .L_pool_ground_pitch_cos, r0
        jsr @r0
        nop
        mov.l .L_pool_ground_pitch_reach, r4
        mov.l .L_pool_ground_pitch_mul, r1
        jsr @r1
        mov r0, r5
        mov.l @r14, r4
        add r0, r4  /* x ahead */
}
