/* FUN_0600B094: CCE's 0600B094-0600B0A5
 * Nothing in the program leads here. */
    .global FUN_0600B094
FUN_0600B094:
    mov.l .L_DAT_06013620_0600B0F8, r6
    mov.l @r6, r3
    mov.w .L_wpool_0600B0DC, r0
    mov.l r4, @(r0, r3)
    mov.l @r6, r3
    add #0x4, r0
    mov.l r5, @(r0, r3)
    bra FUN_0600B388
    mov #0x0, r4
