/* unused_return: CCE's 06034C68-06034C6F
 * Only returns. Nothing calls it. */
    .global unused_return
unused_return:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
