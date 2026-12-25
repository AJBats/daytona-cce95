/* FUN_060333B0: CCE's 060333B0-060333C7
 * Nothing in the program leads here. */
    .global FUN_060333B0
FUN_060333B0:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060333C0, r1
    bt .L_060333BC
    mov.l .L_pool_060333C4, r1
.L_060333BC:
    rts
    mov.l @r1, r4
    .balign 4
.L_pool_060333C0:
    .4byte RENDER_MASTER + 0x2C
.L_pool_060333C4:
    .4byte RENDER_SLAVE + 0x2C
