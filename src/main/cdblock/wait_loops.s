/* wait_loops: CCE's 0600CA8E-0600CAB7
 * Counts r4 down. */
    .global wait_loops
wait_loops:
    add #-0x4, r15
    mov.l r4, @r15
    bra .L_0600CA9C
    nop
.L_0600CA96:
    mov.l @r15, r2
    add #-0x1, r2
    mov.l r2, @r15
.L_0600CA9C:
    mov.l @r15, r3
    cmp/pl r3
    bt .L_0600CA96
    rts
    add #0x4, r15
.L_wpool_0600CAA6:
    .2byte 0xFF0F
    .balign 4
.L_cd_command_0600CAA8:
    .4byte cd_command
.L_cd_status_0600CAAC:
    .4byte cd_status
.L_copy_struct_0600CAB0:
    .4byte copy_struct
.L_pool_0600CAB4:
    .4byte 0x00FFFFFF
