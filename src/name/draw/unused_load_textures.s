/* unused_load_textures: CCE's 060362C8-060362E3
 * load_models for textures, in VDP1's memory and starting on a 32-byte boundary. */
    .global unused_load_textures
unused_load_textures:
    sts.l pr, @-r15
    mov.l .L_TEXTURE_SPACE_060362E0, r6
    mov.l @r6, r1
    neg r1, r0
    and #0x1F, r0
    add r0, r1
    bsr unused_unpack_with_index
    mov.l r1, @r6
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_060362E0:
    .4byte TEXTURE_SPACE
