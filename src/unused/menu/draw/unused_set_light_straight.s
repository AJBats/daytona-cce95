/* unused_set_light_straight: CCE's 0603F424-0603F44F
 * Points the CPU's light vector along z, r4 strong. Only unused_set_light calls it. The name is a
 * guess. */
    .global unused_set_light_straight
unused_set_light_straight:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_06057850_0603F448, r1
    bt .L_0603F430
    mov.l .L_FUN_06057C50_0603F44C, r1
.L_0603F430:
    mov #0x10, r0
    shll16 r0
    dmuls.l r4, r0
    mov #0x0, r0
    mov.l r0, @(0, r1)
    mov.l r0, @(4, r1)
    sts mach, r2
    sts macl, r0
    xtrct r2, r0
    mov.l r0, @(8, r1)
    rts
    mov r1, r0
    .balign 4
.L_DAT_06057850_0603F448:
    .4byte DAT_06057850
.L_FUN_06057C50_0603F44C:
    .4byte FUN_06057C50
