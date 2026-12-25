/* has_save_file: CCE's 0602E680-0602E6CD
 * The same code as the backup program's has_save_file.
 * Nothing in the program leads here. */
    .global has_save_file
has_save_file:
    sts.l pr, @-r15
    mov #0x4, r6
    mov.w .L_wpool_0602E76E, r0
    add r0, r15
    mov.w r4, @r15
    mov r5, r0
    mov.b r0, @(4, r15)
    mov r15, r7
    mov.b @(4, r15), r0
    add #0x8, r7
    mov.w @r15, r4
    extu.b r0, r5
    mov.l .L_DAT_0603BCE8_0602E774, r0
    mov r4, r3
    shll2 r5
    shll2 r4
    mov.l @(r0, r5), r5
    shll r4
    mov.l .L_save_devices_0602E778, r0
    add r3, r4
    mov.l .L_backup_dir_0602E77C, r3
    shll2 r4
    exts.w r4, r4
    mov.w @(r0, r4), r4
    jsr @r3
    extu.w r4, r4
    tst r0, r0
    bt .L_0602E6C2
    mov.w .L_wpool_0602E770, r1
    add r1, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0602E6C2:
    mov #0x0, r0
    mov.w .L_wpool_0602E770, r1
    add r1, r15
    lds.l @r15+, pr
    rts
    nop
