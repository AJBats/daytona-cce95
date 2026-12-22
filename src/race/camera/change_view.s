/* change_view: CCE's 06030A1C-06030A47
 * Starts the camera's move to view r4. */
    .global change_view
change_view:
    mov.l .L_CAMERA_06030ACC, r5
    mov #CAM_VIEW_WANTED, r0
    mov.l @r5, r3
    mov #0x0, r2
    mov.b r4, @(r0, r3)
    mov #0x1, r4
    mov.l @r5, r3
    mov #CAM_CHANGING, r0
    mov.b r4, @(r0, r3)
    mov #CAM_CHANGE_TICKS, r0
    mov.l @r5, r3
    mov.b r2, @(r0, r3)
    mov.l @r5, r3
    mov #CAM_VIEW, r0
    mov.b @(r0, r3), r2
    tst r2, r2
    bf .L_06030A44
    mov #0x30, r0
    mov.l @r5, r3
    mov.b r4, @(r0, r3)
.L_06030A44:
    rts
    nop
