/* cd_leave_folders: CCE's 060098BE-060098CD
 * Goes to the disc's first folder and stops reading files. */
    .global cd_leave_folders
cd_leave_folders:
    mov #-0x1, r5
    mov.l .L_cd_change_folder_06009918, r3
    sts.l pr, @-r15
    jsr @r3
    mov #0x17, r4
    mov.l .L_cd_stop_file_0600991C, r2
    jmp @r2
    lds.l @r15+, pr
