/* show_car_from_outside: CCE's 06031BCE-06031BE1
 * Has the camera's own car drawn, and no hood. */
    .global show_car_from_outside
show_car_from_outside:
    mov #0x0, r2
    mov.l .L_CAMERA_06031C58, r4
    mov #0x30, r0
    mov.l @r4, r3
    mov.b r2, @(r0, r3)
    mov.l @r4, r3
    mov #0x1, r2
    mov #0x31, r0
    rts
    mov.b r2, @(r0, r3)
