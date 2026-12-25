/* FUN_0602B344: CCE's 0602B344-0602B361
 * Nothing in the program leads here. */
    .global FUN_0602B344
FUN_0602B344:
    mov.w @(128, gbr), r0
    and #0xE, r0
    mov r0, r1
    mova DAT_0602B35C, r0
    mov.w @(r0, r1), r1
    mov.b @(5, r7), r0
    or #0x4, r0
    mov.b r0, @(5, r7)
    mov r1, r0
    rts
    mov.w r0, @(28, r7)
    nop
    .balign 4
DAT_0602B35C:
    .byte 0x01, 0xF0, 0x01, 0xFF, 0x01, 0xE0
