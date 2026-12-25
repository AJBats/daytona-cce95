/* color_offset_on: CCE's 0602E738-0602E76F
 * Turns on the screens' color offset, by the light the race is in. */
    .global color_offset_on
color_offset_on:
    mov.l .L_pool_0602E768, r4
    mov.l .L_pool_0602E76C, r3
    mov.b @r3, r0
    cmp/eq #0x3, r0
    bt .L_0602E748
    mov #0x42, r1
    bra .L_0602E74C
    mov.w r1, @r4
.L_0602E748:
    mov #0x43, r0
    mov.w r0, @r4
.L_0602E74C:
    rts
    nop
.L_wpool_0602E750:
    .2byte 0x1770
.L_wpool_0602E752:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E754:
    .4byte main_divide_unsigned
.L_pool_0602E758:
    .4byte main_divide_long
.L_put_tiles_0602E75C:
    .4byte put_tiles
.L_pool_0602E760:
    .4byte main_modulo_unsigned
.L_clear_screens_0602E764:
    .4byte clear_screens
.L_pool_0602E768:
    .4byte VDP2_CLOFEN
.L_pool_0602E76C:
    .4byte BACKGROUND_CHOICE
