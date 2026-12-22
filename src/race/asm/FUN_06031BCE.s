/* FUN_06031BCE: CCE's 06031BCE-06031BE1 */
    .global FUN_06031BCE
FUN_06031BCE:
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
