/* FUN_0600B932: CCE's 0600B932-0600B939 */
    .global FUN_0600B932
FUN_0600B932:
    add #0xC, r4
    mov #0x4C, r0
    rts
    mov.l @(r0, r4), r0
