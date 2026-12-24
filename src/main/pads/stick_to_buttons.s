/* stick_to_buttons: CCE's 060067E4-0600683B
 * Gives the d-pad bits for where an analogue stick is. */
    .global stick_to_buttons
stick_to_buttons:
    mov.b @(4, r4), r0
    mov #0x40, r3
    extu.b r0, r7
    extu.w r7, r6
    cmp/ge r3, r6
    bt/s .L_060067F4
    mov #0x0, r5
    mov.w .L_wpool_06006830, r5
.L_060067F4:
    mov.w .L_wpool_06006832, r7
    cmp/gt r7, r6
    bf/s .L_06006800
    mov.b @(5, r4), r0
    mov.l .L_pool_06006838, r2
    or r2, r5
.L_06006800:
    extu.b r0, r6
    extu.w r6, r3
    mov #0x40, r2
    cmp/ge r2, r3
    bt/s .L_06006810
    extu.w r6, r6
    mov.w .L_wpool_06006834, r1
    or r1, r5
.L_06006810:
    cmp/gt r7, r6
    bf/s .L_0600681A
    mov.b @(2, r4), r0
    mov.w .L_wpool_06006836, r2
    or r2, r5
.L_0600681A:
    extu.b r0, r0
    shll8 r0
    mov r0, r3
    mov.b @(3, r4), r0
    extu.b r0, r0
    add r0, r3
    not r3, r3
    or r5, r3
    not r3, r4
    rts
    mov r4, r0
.L_wpool_06006830:
    .2byte 0x4000
.L_wpool_06006832:
    .2byte 0x00C0
.L_wpool_06006834:
    .2byte 0x1000
.L_wpool_06006836:
    .2byte 0x2000
    .balign 4
.L_pool_06006838:
    .4byte 0x00008000
