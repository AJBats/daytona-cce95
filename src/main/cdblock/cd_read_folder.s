/* cd_read_folder: CCE's 0600C890-0600C8B7
 * CD block command 71: reads the folder's list from file number r5 on. */
    .global cd_read_folder
cd_read_folder:
    mov.l r14, @-r15
    mov #0x0, r6
    sts.l pr, @-r15
    mov #0x71, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r6, @r14
    mov r4, r0
    mov.l r6, @(4, r14)
    mov.b r3, @r14
    mov.l r5, @(4, r14)
    mov.b r0, @(4, r14)
    mov.w .L_wpool_0600C9AA, r4
    mov.l .L_cd_command_status_0600C9AC, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
