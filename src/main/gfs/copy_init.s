/* copy_init: CCE's 0600D394-0600D3C9
 * Clears a file's copying record. */
    .global copy_init
copy_init:
    mov.l r14, @-r15
    mov #0x1, r3
    mov.l r13, @-r15
    mov r4, r14
    sts.l pr, @-r15
    mov #0x0, r13
    mov.l r13, @r14
    mov r3, r5
    mov.l r13, @(4, r14)
    mov.l r13, @(8, r14)
    mov.l r13, @(12, r14)
    mov.l r13, @(16, r14)
    mov.l r3, @(20, r14)
    mov.l r13, @(24, r14)
    mov.l r13, @(28, r14)
    mov.l r13, @(32, r14)
    bsr copy_set_unit
    mov r14, r4
    mov.l r13, @(52, r14)
    mov #0x3, r5
    bsr copy_set_mode
    mov r14, r4
    lds.l @r15+, pr
    mov r14, r0
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
