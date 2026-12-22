/* set_lens_context: CCE's 060456C2-060456EB
 * Sets the lens of the context in GBR. */
    .global set_lens_context
set_lens_context:
    mov r4, r0
    bra .L_060456CC
    mov.w r0, @(140, gbr)
    /* set_near_plane_context (CCE's 060456C8): Sets how near the context in GBR draws. */
    .global set_near_plane_context
set_near_plane_context:
    mov r4, r0
    mov.l r0, @(0, gbr)
    .global FUN_060456CC
FUN_060456CC:
.L_060456CC:
xref_060456CC:
    mov #-0x1, r1
    shll8 r1
    mov.l @(0, gbr), r0
    mov.l r0, @(0, r1)
    mov.w @(140, gbr), r0
    mov.l r0, @(16, r1)
    mov #0x0, r0
    mov.l r0, @(20, r1)
    mov.l @(28, r1), r0
    rts
    mov.l r0, @(12, gbr)
.L_wpool_060456E2:
    .2byte 0x0000
    .balign 4
.L_pool_060456E4:
    .4byte 0x06057800
.L_pool_060456E8:
    .4byte 0x06057C00
