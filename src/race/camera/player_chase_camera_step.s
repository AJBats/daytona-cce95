/* player_chase_camera_step: CCE's 0603004C-0603008F
 * chase_camera_step for player r4 with that player's pad. */
    .global player_chase_camera_step
player_chase_camera_step:
    add #-0x4, r15
    mov.b r4, @r15
    mov.b @r15, r5
    mov r5, r3
    mov.b @r15, r4
    shll r5
    add r3, r5
    shll2 r5
    mov.l .L_PADS_0603008C, r3
    exts.b r5, r5
    add r3, r5
    bra chase_camera_step
    add #0x4, r15
.L_wpool_06030066:
    .2byte 0xFFFF
    .balign 4
.L_CURRENT_PLAYER_06030068:
    .4byte CURRENT_PLAYER
.L_pool_0603006C:
    .4byte main_print_fixed
.L_CAMERA_06030070:
    .4byte CAMERA
.L_pool_06030074:
    .4byte main_text_address
.L_pool_06030078:
    .4byte main_print_number
.L_pool_0603007C:
    .4byte main_print_digit
.L_CAMERA_CAR_06030080:
    .4byte CAMERA_CAR
.L_pool_06030084:
    .4byte DAT_0604F0D0
.L_pool_06030088:
    .4byte DAT_0604F0A0
.L_PADS_0603008C:
    .4byte PADS
