/* bucket_add: CCE's 06045E06-06045E43
 * Puts a VDP1 command in the depth bucket for r4, linked after the last one there. r0 = its slot; gives the slot of the
 * polygon's last command. */
    .global bucket_add
bucket_add:
    mov r0, r3
    mov.b @(155, gbr), r0
    mov r0, r5
    add #-0x4, r5
    mov r3, r0
    bucket_add_inline r5
    rts
    nop
    .balign 4
