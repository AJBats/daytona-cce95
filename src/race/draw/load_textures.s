/* load_textures: CCE's 0604828C-060482A7
 * load_models for textures, in VDP1's memory and starting on a 32-byte boundary. */
    .global load_textures
load_textures:
    sts.l pr, @-r15
    mov.l .L_pool_060482A4, r6
    mov.l @r6, r1
    neg r1, r0
    and #0x1F, r0
    add r0, r1
    bsr unpack_with_index
    mov.l r1, @r6
    lds.l @r15+, pr
    rts
    nop
.L_wpool_060482A2:
    .2byte 0x0000
    .balign 4
.L_pool_060482A4:
    .4byte TEXTURE_SPACE
