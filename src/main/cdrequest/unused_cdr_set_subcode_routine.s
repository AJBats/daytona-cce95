/* unused_cdr_set_subcode_routine: CCE's 060100DA-060100FF
 * Sets a routine to call on each sector's subcode. */
    .global unused_cdr_set_subcode_routine
unused_cdr_set_subcode_routine:
    mov #0x4C, r0
    mov.l .L_cdr_memory_060100F8, r6
    mov.l @r6, r3
    mov.l r4, @(r0, r3)
    mov #0x50, r0
    mov.l @r6, r3
    rts
    mov.l r5, @(r0, r3)
.L_wpool_060100EA:
    .2byte 0x01E4
.L_wpool_060100EC:
    .2byte 0x01DC
.L_wpool_060100EE:
    .2byte 0x01E0
.L_wpool_060100F0:
    .2byte 0x0304
    .2byte 0xFFFF
    .balign 4
.L_cd_get_flags_060100F4:
    .4byte cd_get_flags
.L_cdr_memory_060100F8:
    .4byte cdr_memory
.L_cd_last_status_060100FC:
    .4byte cd_last_status
