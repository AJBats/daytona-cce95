/* FUN_06030824: CCE's 06030824-0603083B */
    .global FUN_06030824
FUN_06030824:
    mov.l .L_CAMERA_06030874, r5
    mov #0x0, r4
    mov.l @r5, r3
    mov #CAM_SCRIPT_KEY, r0
    mov.w r4, @(r0, r3)
    mov #CAM_SCRIPT_TICKS, r0
    mov.l @r5, r3
    mov.w r4, @(r0, r3)
    mov.l @r5, r3
    mov #CAM_SCRIPT_DONE, r0
    rts
    mov.w r4, @(r0, r3)
