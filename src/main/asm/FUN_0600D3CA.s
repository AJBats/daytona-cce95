/* FUN_0600D3CA: CCE's 0600D3CA-0600D3D5 */
    .global FUN_0600D3CA
FUN_0600D3CA:
    mov.l @(56, r4), r0
    mov.l r5, @(56, r4)
    mov #0x0, r5
    mov.l r5, @(36, r4)
    rts
    mov.l r5, @(40, r4)
