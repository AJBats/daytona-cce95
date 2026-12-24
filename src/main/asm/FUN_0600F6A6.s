/* FUN_0600F6A6: CCE's 0600F6A6-0600F6AD */
    .global FUN_0600F6A6
FUN_0600F6A6:
    mov.l .L_DAT_060136EC_0600F830, r2
    mov.l @r2, r3
    rts
    mov.l r4, @(60, r3)
