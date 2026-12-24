/* set_sound_values: CCE's 06007940-06007959
 * Writes the four longs at r5 to the driver's memory, group r4 of two (25A06F00, 25A06F20). */
    .global set_sound_values
set_sound_values:
    mov.l .L_sound_value_groups_060079D8, r0
    extu.b r4, r4
    mov.l @r5+, r3
    shll2 r4
    mov.l @(r0, r4), r4
    mov.l r3, @r4
    mov.l @r5+, r3
    mov.l r3, @(4, r4)
    mov.l @r5+, r3
    mov.l r3, @(8, r4)
    mov.l @r5, r2
    rts
    mov.l r2, @(12, r4)
