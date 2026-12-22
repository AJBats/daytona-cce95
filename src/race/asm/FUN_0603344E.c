/* FUN_0603344E  0x0603344E-0x0603353B  (generated naked asm shim) */
int FUN_0603344E(void) asm {
        /* == Ultimate: near_clip == */
    near_clip_transform:
        mov.l @(4, r1), r13
        add r1, r13
        mov.w @(0, r1), r0
        mov r0, r11
        mov.l @(28, r14), r10
        mov.l @(0, r14), r9  /* the near distance */
        mov.l .L_pool_near_clip_shadow_at, r0
        mov.l @r0, r0
        cmp/eq r1, r0
        bf near_clip_rule_set
        mov.l .L_pool_near_clip_k_all, r9  /* the shadow: every vertex by DUSA's rule */
    near_clip_rule_set:
        mov.w @(140, gbr), r0
        mov r0, r7
        add #-8, r15
        mov r15, r5
        mov.w .L_wpool_near_clip_k_ff00, r6
        mov.l .L_pool_near_clip_k_220, r4
        add r14, r4
    near_clip_loop:
        mov.w @r13+, r12
        mov.w @r13+, r1
        mov.w @r13+, r2
        mov.l r1, @(0, r5)
        mov.l r2, @(4, r5)
        mov.l @r4+, r1
        dmuls.l r1, r12
        mov.l r7, @(16, r6)
        mov #0, r1
        mac.l @r4+, @r5+
        mac.l @r4+, @r5+
        add #-8, r5
        mov.l @r4+, r8
        sts mach, r0
        sts macl, r3
        add #-48, r4
        xtrct r0, r3
        add r8, r3
        mov.l @r4+, r0
        dmuls.l r0, r12
        mov.l r3, @(0, r6)
        mov.l r1, @(20, r6)
        mac.l @r4+, @r5+
        and r6, r3
        mov.l r3, @(4, r10)
        mac.l @r4+, @r5+
        add #-8, r5
        mov.l @r4+, r8
        sts mach, r0
        sts macl, r1
        mov.l @r4+, r2
        dmuls.l r2, r12
        xtrct r0, r1
        add r8, r1
        mac.l @r4+, @r5+
        mac.l @r4+, @r5+
        add #-8, r5
        mov.l @r4+, r8
        sts mach, r0
        sts macl, r2
        xtrct r0, r2
        add r8, r2
        cmp/gt r3, r9
        bt near_clip_to_near
        mov.l @(28, r6), r3
        dmuls.l r3, r1
        neg r2, r2
        sts mach, r0
        dmuls.l r3, r2
        mov.w r0, @(0, r10)
        sts mach, r0
        mov.w r0, @(2, r10)
    near_clip_next:
        dt r11
        bf/s near_clip_loop
        add #16, r10
        rts
        add #8, r15
    near_clip_to_near:  /* nearer than the near distance */
        mov.l .L_pool_near_clip_near_at, r0
        jmp @r0
        nop
    .L_wpool_near_clip_k_ff00:
        .2byte 0xFF00
    .L_pool_near_clip_k_220:
        .4byte 0x00000220
    .L_pool_near_clip_near_at:
        .4byte near_clip_near
    .L_pool_near_clip_shadow_at:
        .4byte 0x060565E4  /* the car shadow model */
    .L_pool_near_clip_k_all:
        .4byte 0x7FFFFFFF
        /* == Ultimate: car_choice == */
        /* T = player r1's car is on DUSA's body: the secret car always, a car with */
        /* a choice (the Hornet, the '95 liveries) in the attract or with DUSA's */
        /* body chosen. Uses r0-r2. */
    car_choice_is_dusa:
        mov r1, r0
        shll r0
        add r1, r0
        shll r0  /* player x 6 */
        mov.l .L_pool_car_choice_cars_at, r2
        mov.b @(r0, r2), r0
        mov.l .L_pool_car_choice_bodies_at, r2
        mov.b @(r0, r2), r0
        cmp/eq #1, r0
        bf/s car_choice_is_done
        shlr r0  /* no choice: T = DUSA's body always (3) or never (0) */
        mov.l .L_pool_car_choice_demo_at, r2
        mov.b @r2, r0
        tst r0, r0
        bf car_choice_is_attract
        mov.l .L_pool_car_choice_choice_at, r2
        add r1, r2
        mov.b @r2, r0
        rts
        tst r0, r0  /* DUSA's body chosen */
    car_choice_is_attract:
        sett
    car_choice_is_done:
        rts
        nop
        nop  /* align */
    .L_pool_car_choice_cars_at:
        .4byte 0x060540B6  /* each player's car, from 0, 6 bytes apart */
    .L_pool_car_choice_bodies_at:
        .4byte .L_wpool_car_choice_bodies
    .L_pool_car_choice_demo_at:
        .4byte 0x0601335C  /* the attract's demo, 0 outside it */
    .L_pool_car_choice_choice_at:
        .4byte 0x002FC3A9
}
