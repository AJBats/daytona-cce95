/* FUN_0602879C: CCE's 0602879C-06028863
 * Nothing in the program leads here. */
    .global FUN_0602879C
FUN_0602879C:
    mov.l r14, @-r15
    mov #0x3, r6
    mov.l .L_check_state_06028854, r3
    mov r6, r5
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov #0x10, r12
    mov.l .L_unused_draw_two_digits_0602884C, r13
    mov.l .L_pool_06028850, r14
    mov.l r12, @-r15
    mov r14, r7
    jsr @r13
    mov.b @r3, r4
    mov.l r12, @-r15
    mov r14, r7
    mov.l .L_memory_state_06028858, r2
    mov #0x6, r6
    mov #0x3, r5
    jsr @r13
    mov.b @r2, r4
    mov r14, r7
    mov.l .L_tried_unused_0602885C, r3
    mov #0x9, r6
    mov.l r12, @-r15
    mov #0x3, r5
    jsr @r13
    mov.b @r3, r4
    mov.l r12, @-r15
    mov r14, r7
    mov.l .L_tried_unused_2_06028860, r2
    mov #0xC, r6
    mov #0x3, r5
    jsr @r13
    mov.b @r2, r4
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060287EE:
    .2byte 0x0200
.L_wpool_060287F0:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_060287F4:
    .4byte 0x00238844
.L_pool_060287F8:
    .4byte 0x25E20000
.L_pool_060287FC:
    .4byte 0x00231A84
.L_copy_bytes_06028800:
    .4byte copy_bytes
.L_pool_06028804:
    .4byte 0x25E66000
.L_pool_06028808:
    .4byte 0x25E64000
.L_pool_0602880C:
    .4byte 0x00238848
.L_put_full_map_06028810:
    .4byte put_full_map
.L_pool_06028814:
    .4byte 0x0023AEC8
.L_load_colours_06028818:
    .4byte load_colours
.L_pool_0602881C:
    .4byte 0x0024CD88
.L_pool_06028820:
    .4byte 0x0023B0C8
.L_pool_06028824:
    .4byte 0x0024CD8C
.L_pool_06028828:
    .4byte 0x0024F40C
.L_pool_0602882C:
    .4byte 0x0022F200
.L_pool_06028830:
    .4byte 0x00220000
.L_pool_06028834:
    .4byte 0x0022F204
.L_pool_06028838:
    .4byte 0x00231884
.L_pool_0602883C:
    .4byte 0x00249BC4
.L_pool_06028840:
    .4byte 0x00231A84
.L_pool_06028844:
    .4byte 0x00249BC8
.L_pool_06028848:
    .4byte 0x0024C248
.L_unused_draw_two_digits_0602884C:
    .4byte unused_draw_two_digits
.L_pool_06028850:
    .4byte 0x25E60000
.L_check_state_06028854:
    .4byte check_state
.L_memory_state_06028858:
    .4byte memory_state
.L_tried_unused_0602885C:
    .4byte tried_unused
.L_tried_unused_2_06028860:
    .4byte tried_unused_2
