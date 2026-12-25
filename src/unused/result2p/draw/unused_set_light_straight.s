/* unused_set_light_straight: CCE's 06031B5C-06031B87
 * Points the CPU's light vector along z, r4 strong. The name is a guess. */
    .global unused_set_light_straight
unused_set_light_straight:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_06057850_06031B80, r1
    bt .L_06031B68
    mov.l .L_DAT_06057C50_06031B84, r1
.L_06031B68:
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
.L_DAT_06057850_06031B80:
    .4byte DAT_06057850
.L_DAT_06057C50_06031B84:
    .4byte DAT_06057C50
