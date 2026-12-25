/* unused_set_light_straight: CCE's 060349E4-06034A0F
 * Points the CPU's light vector along z, r4 strong. The name is a guess. */
    .global unused_set_light_straight
unused_set_light_straight:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_06034A08, r1
    bt .L_060349F0
    mov.l .L_pool_06034A0C, r1
.L_060349F0:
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
.L_pool_06034A08:
    .4byte RENDER_MASTER + 0x50
.L_pool_06034A0C:
    .4byte RENDER_SLAVE + 0x50
