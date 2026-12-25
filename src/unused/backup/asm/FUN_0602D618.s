/* FUN_0602D618: CCE's 0602D618-0602D62F
 * Nothing in the program leads here. */
    .global FUN_0602D618
FUN_0602D618:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_0602D628, r1
    bt .L_0602D624
    mov.l .L_pool_0602D62C, r1
.L_0602D624:
    rts
    mov.l @r1, r4
    .balign 4
.L_pool_0602D628:
    .4byte RENDER_MASTER + 0x2C
.L_pool_0602D62C:
    .4byte RENDER_SLAVE + 0x2C
