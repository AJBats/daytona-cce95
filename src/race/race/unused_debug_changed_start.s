/* unused_debug_changed_start: CCE's 06030E32-06030E43
 * Has the slave CPU run unused_debug_changed. Nothing calls it. */
    .global unused_debug_changed_start
unused_debug_changed_start:
    sts.l pr, @-r15
    mov.l .L_pool_06030EB4, r3
    mov.l .L_pool_06030EC0, r2
    jsr @r2
    mov.w r4, @r3
    mov.l .L_unused_debug_changed_06030EC4, r4
    mov.l .L_pool_06030E98, r3
    jmp @r3
    lds.l @r15+, pr
