/* unused_set_screen_middle: CCE's 06038040-06038057
 * The same code as the backup program's unused_set_screen_middle.
 * Nothing in the program leads here. */
    .global unused_set_screen_middle
unused_set_screen_middle:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_0605782C_06038050, r1
    bt .L_0603804C
    mov.l .L_FUN_06057C2C_06038054, r1
.L_0603804C:
    rts
    mov.l r4, @r1
    .balign 4
.L_DAT_0605782C_06038050:
    .4byte DAT_0605782C
.L_FUN_06057C2C_06038054:
    .4byte FUN_06057C2C
