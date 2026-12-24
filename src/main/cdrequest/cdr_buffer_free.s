/* cdr_buffer_free: CCE's 0600F4D4-0600F503
 * r0 = how many sectors of the buffer are free. */
    .global cdr_buffer_free
cdr_buffer_free:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l .L_cd_get_buffer_size_0600F594, r3
    mov r15, r6
    mov r15, r5
    add #0x8, r5
    mov r15, r4
    add #0x4, r4
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600F4F6
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov #-0xA, r0
.L_0600F4F6:
    bsr cdr_keep_status
    nop
    mov.l @r15, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
