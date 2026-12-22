/* replay_camera_setup: CCE's 060336FA-06033717
 * Sets the trackside camera's view and fades in. */
    .global replay_camera_setup
replay_camera_setup:
    mov #0x0, r5
    mov.l .L_CAMERAS_060337EC, r4
    mov #0x4C, r0
    mov r4, r3
    add #CAM_VIEW_KEYS, r3
    mov.w r5, @r3
    mov #0x40, r2
    mov.w r5, @(r0, r4)
    mov #0x10, r3
    mov #0x4E, r0
    mov.w r3, @(r0, r4)
    mov.l .L_fade_in_060337F0, r3
    mov #0x50, r0
    jmp @r3
    mov.w r2, @(r0, r4)
