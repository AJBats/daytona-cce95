/* FUN_06033398: CCE's 06033398-060333AF
 * Nothing in the program leads here. */
    .global FUN_06033398
FUN_06033398:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060333A8, r1
    bt .L_060333A4
    mov.l .L_pool_060333AC, r1
.L_060333A4:
    rts
    mov.l r4, @r1
    .balign 4
.L_pool_060333A8:
    .4byte RENDER_MASTER + 0x2C
.L_pool_060333AC:
    .4byte RENDER_SLAVE + 0x2C
