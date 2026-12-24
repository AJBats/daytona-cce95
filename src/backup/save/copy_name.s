/* copy_name: CCE's 06035360-06035373
 * Copies the string r5 to r4 by the kernel. */
    .global copy_name
copy_name:
    sts.l pr, @-r15
    mov r5, r1
    mov.l .L_pool_06035370, r3
    jsr @r3
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_06035370:
    .4byte main_copy_text
