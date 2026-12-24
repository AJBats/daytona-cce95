/* load_message_colours: CCE's 0602AB30-0602AB73
 * Clears the layer and loads the colours of the messages and choices. */
    .global load_message_colours
load_message_colours:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0602AC66, r12
    mov.l .L_pool_0602AC70, r5
    mov.l .L_pool_0602AC74, r4
    mov.l .L_fill_map_char_0602AC78, r3
    jsr @r3
    mov r12, r6
    mov.l .L_pool_0602AC70, r5
    mov.l .L_pool_0602AC7C, r4
    mov.l .L_fill_map_char_0602AC78, r2
    jsr @r2
    mov r12, r6
    mov.l .L_load_colours_0602AC80, r13
    mov.w .L_wpool_0602AC68, r14
    mov r14, r6
    mov.l .L_pool_0602AC84, r4
    jsr @r13
    mov r12, r5
    mov r14, r6
    mov.l .L_pool_0602AC84, r4
    jsr @r13
    mov #0x0, r5
    mov.w .L_wpool_0602AC6A, r5
    mov.l .L_pool_0602AC88, r4
    jsr @r13
    mov r14, r6
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
