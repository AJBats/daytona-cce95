/* FUN_06038058: CCE's 06038058-0603806F
 * Nothing in the program leads here. */
    .global FUN_06038058
FUN_06038058:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_0605782C_06038068, r1
    bt .L_06038064
    mov.l .L_FUN_06057C2C_0603806C, r1
.L_06038064:
    rts
    mov.l @r1, r4
    .balign 4
.L_DAT_0605782C_06038068:
    .4byte DAT_0605782C
.L_FUN_06057C2C_0603806C:
    .4byte FUN_06057C2C
