/* cdr_not_asked: CCE's 0600F5D0-0600F647
 * r0 = 1 if nothing of kind r4 is asked for. */
    .global cdr_not_asked
cdr_not_asked:
    mov.l .L_cdr_memory_0600F644, r3
    mov r4, r0
    cmp/eq #0x0, r0
    bt/s .L_0600F5FA
    mov.l @r3, r5
    cmp/eq #0x1, r0
    bt .L_0600F5FE
    cmp/eq #0x2, r0
    bt .L_0600F604
    cmp/eq #0x3, r0
    bt .L_0600F60A
    cmp/eq #0x4, r0
    bt .L_0600F610
    cmp/eq #0x5, r0
    bt .L_0600F616
    cmp/eq #0x6, r0
    bt .L_0600F61C
    cmp/eq #0x7, r0
    bt .L_0600F622
    bra .L_0600F626
    nop
.L_0600F5FA:
    bra .L_0600F624
    mov #0x58, r0
.L_0600F5FE:
    mov.w .L_wpool_0600F634, r0
    bra .L_0600F624
    nop
.L_0600F604:
    mov.w .L_wpool_0600F636, r0
    bra .L_0600F624
    nop
.L_0600F60A:
    mov.w .L_wpool_0600F638, r0
    bra .L_0600F624
    nop
.L_0600F610:
    mov.w .L_wpool_0600F63A, r0
    bra .L_0600F624
    nop
.L_0600F616:
    mov.w .L_wpool_0600F63C, r0
    bra .L_0600F624
    nop
.L_0600F61C:
    mov.w .L_wpool_0600F63E, r0
    bra .L_0600F624
    nop
.L_0600F622:
    mov.w .L_wpool_0600F640, r0
.L_0600F624:
    mov.l @(r0, r5), r4
.L_0600F626:
    tst r4, r4
    bf .L_0600F62E
    rts
    mov #0x1, r0
.L_0600F62E:
    mov #0x0, r0
    rts
    nop
.L_wpool_0600F634:
    .2byte 0x0304
.L_wpool_0600F636:
    .2byte 0x030C
.L_wpool_0600F638:
    .2byte 0x0328
.L_wpool_0600F63A:
    .2byte 0x0338
.L_wpool_0600F63C:
    .2byte 0x0348
.L_wpool_0600F63E:
    .2byte 0x01E0
.L_wpool_0600F640:
    .2byte 0x0360
    .2byte 0xFFFF
    .balign 4
.L_cdr_memory_0600F644:
    .4byte cdr_memory
