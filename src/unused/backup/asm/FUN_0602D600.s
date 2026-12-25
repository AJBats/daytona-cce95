/* FUN_0602D600: CCE's 0602D600-0602D617
 * Nothing in the program leads here. */
    .global FUN_0602D600
FUN_0602D600:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_0602D610, r1
    bt .L_0602D60C
    mov.l .L_pool_0602D614, r1
.L_0602D60C:
    rts
    mov.l r4, @r1
    .balign 4
.L_pool_0602D610:
    .4byte RENDER_MASTER + 0x2C
.L_pool_0602D614:
    .4byte RENDER_SLAVE + 0x2C
