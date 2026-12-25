/* has_save_file: CCE's 06037890-060378DD
 * The same code as the backup program's has_save_file.
 * Nothing in the program leads here. */
    .global has_save_file
has_save_file:
    sts.l pr, @-r15
    mov #0x4, r6
    mov.w .L_wpool_0603797E, r0
    add r0, r15
    mov.w r4, @r15
    mov r5, r0
    mov.b r0, @(4, r15)
    mov r15, r7
    mov.b @(4, r15), r0
    add #0x8, r7
    mov.w @r15, r4
    extu.b r0, r5
    mov.l .L_DAT_060410EC_06037984, r0
    mov r4, r3
    shll2 r5
    shll2 r4
    mov.l @(r0, r5), r5
    shll r4
    mov.l .L_DAT_06056A20_06037988, r0
    add r3, r4
    mov.l .L_FUN_06057BD0_0603798C, r3
    shll2 r4
    exts.w r4, r4
    mov.w @(r0, r4), r4
    jsr @r3
    extu.w r4, r4
    tst r0, r0
    bt .L_060378D2
    mov.w .L_wpool_06037980, r1
    add r1, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_060378D2:
    mov #0x0, r0
    mov.w .L_wpool_06037980, r1
    add r1, r15
    lds.l @r15+, pr
    rts
    nop
