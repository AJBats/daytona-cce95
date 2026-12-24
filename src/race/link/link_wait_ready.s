/* link_wait_ready: CCE's 06034C70-06034CEB
 * r0 = 0 when both consoles have said they're ready, else -1. */
    .global link_wait_ready
link_wait_ready:
    mov.w .L_wpool_06034C8C, r4
    mov.l .L_pool_06034CDC, r3
    mov.l .L_pool_06034CE0, r5
    mov.w r4, @r3
    mov.l @(16, r5), r2
    cmp/eq r4, r2
    bf .L_06034CE4
    mov.l @(36, r5), r0
    cmp/eq r4, r0
    bf .L_06034CE4
    bra .L_06034CE6
    mov #0x0, r4
.L_wpool_06034C88:
    .2byte 0x01BD
.L_wpool_06034C8A:
    .2byte 0x0404
.L_wpool_06034C8C:
    .2byte 0x2000
.L_wpool_06034C8E:
    .2byte 0xFFFF
    .balign 4
.L_pool_06034C90:
    .4byte DAT_0605492C
.L_pool_06034C94:
    .4byte DAT_06052248
.L_clear_screens_06034C98:
    .4byte clear_screens
.L_screens_setup_06034C9C:
    .4byte screens_setup
.L_screen_off_06034CA0:
    .4byte screen_off
.L_fade_reset_06034CA4:
    .4byte fade_reset
.L_fade_to_06034CA8:
    .4byte fade_to
.L_pool_06034CAC:
    .4byte 0x25F80020
.L_pool_06034CB0:
    .4byte 0x25F800F0
.L_pool_06034CB4:
    .4byte 0x002BB000
.L_pool_06034CB8:
    .2byte 0x002B
.L_06034CBA:
    .2byte 0xB004
    .balign 4
.L_pool_06034CBC:
    .4byte 0x25E20040
.L_pool_06034CC0:
    .4byte 0x002BB010
.L_pool_06034CC4:
    .2byte 0x25F0
.L_06034CC6:
    .2byte 0x0400
    .balign 4
.L_pool_06034CC8:
    .4byte 0x002BB00C
.L_pool_06034CCC:
    .4byte 0x002BB008
.L_pool_06034CD0:
    .4byte 0x25E6A000
.L_put_tiles_06034CD4:
    .4byte put_tiles
.L_screen_on_06034CD8:
    .4byte screen_on
.L_pool_06034CDC:
    .4byte main_link_send_value
.L_pool_06034CE0:
    .2byte 0x0601
.L_06034CE2:
    .2byte 0x33B4
.L_06034CE4:
    mov #-0x1, r4
.L_06034CE6:
    rts
    mov r4, r0
.L_wpool_06034CEA:
    .2byte 0x0000
