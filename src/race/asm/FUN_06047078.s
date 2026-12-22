/* FUN_06047078: CCE's 06047078-0604708B */
    .global FUN_06047078
FUN_06047078:
    mov.l @(0, r10), r0
    mov.l r0, @(0, r11)
    mov.l @(4, r10), r0
    mov.l r0, @(4, r11)
    add #0x8, r11
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    rts
    nop
