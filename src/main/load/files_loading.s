/* files_loading: CCE's 06006058-0600605D
 * r0 = load_result: 0 when no file is being loaded. */
    .global files_loading
files_loading:
    mov.l .L_load_result_060060E4, r3
    rts
    mov.l @r3, r0
