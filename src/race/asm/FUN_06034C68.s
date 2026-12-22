/* FUN_06034C68: CCE's 06034C68-06034C6F */
    .global FUN_06034C68
FUN_06034C68:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
