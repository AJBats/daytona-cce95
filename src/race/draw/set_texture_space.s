/* set_texture_space: CCE's 06048254-06048277
 * Sets where load_textures unpacks the next textures to. Two unused functions that read the
 * places back follow it. */
    .global set_texture_space
set_texture_space:
    mov.l .L_pool_0604825C, r0
    rts
    mov.l r4, @r0
.L_wpool_0604825A:
    .2byte 0x0000
    .balign 4
.L_pool_0604825C:
    .4byte TEXTURE_SPACE
    mov.l .L_pool_06048268, r0
    rts
    mov.l @r0, r0
.L_wpool_06048266:
    .2byte 0x0000
    .balign 4
.L_pool_06048268:
    .4byte MODEL_SPACE
    mov.l .L_pool_06048274, r0
    rts
    mov.l @r0, r0
.L_wpool_06048272:
    .2byte 0x0000
    .balign 4
.L_pool_06048274:
    .4byte TEXTURE_SPACE
