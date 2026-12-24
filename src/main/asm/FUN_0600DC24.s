/* FUN_0600DC24: CCE's 0600DC24-0600DC37 */
    .global FUN_0600DC24
FUN_0600DC24:
    add #0x6C, r4
    mov #0x4, r3
    mov.l r6, @(36, r4)
    mov.l r5, @(40, r4)
    rts
    mov.l r3, @(56, r4)
.L_wpool_0600DC30:
    .2byte 0x044C
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013620_0600DC34:
    .4byte DAT_06013620
