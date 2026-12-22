/* camera_to_view_2: CCE's 0602FCD4-0602FCFD
 * Puts the camera in view 2, behind the car, at once. */
    .global camera_to_view_2
camera_to_view_2:
    mov.l .L_CAMERA_0602FDF8, r4
    mov #0x2, r2
    mov.l @r4, r3
    mov #CAM_VIEW, r0
    mov.b r2, @(r0, r3)
    mov #0x0, r5
    mov.l @r4, r3
    mov #CAM_CHANGING, r0
    mov.b r5, @(r0, r3)
    mov #0x1, r2
    mov.l @r4, r3
    mov #0x30, r0
    mov.b r5, @(r0, r3)
    mov #0x31, r0
    mov.l @r4, r3
    mov.b r2, @(r0, r3)
    mov.l @r4, r3
    mov.l r5, @(52, r3)
    mov.l @r4, r2
    bra camera_to_car
    mov.l r5, @(56, r2)
