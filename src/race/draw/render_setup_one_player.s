/* render_setup_one_player: CCE's 06045368-060453B7
 * One player's view: clears the depth buckets and sets up VDP1's list and both CPUs' render
 * contexts (06057800 master, 06057C00 slave). */
    .global render_setup_one_player
render_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_clear_buckets_0604539C, r0
    jsr @r0
    nop
    mov.l .L_camera_setup_select_060453A0, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    .global FUN_06045378
FUN_06045378:
xref_06045378:
    sts.l pr, @-r15
    mov.l .L_pool_060453A4, r4
    mov.l .L_pool_060453A8, r14
    bsr render_context_init
    nop
    mov.l .L_pool_060453AC, r4
    mov.l .L_pool_060453B0, r14
    bsr render_context_init
    nop
    mov.l .L_fill_grey_gouraud_060453B4, r0
    jsr @r0
    nop
    bsr facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0604539A:
    .2byte 0x0000
    .balign 4
.L_clear_buckets_0604539C:
    .4byte clear_buckets
.L_camera_setup_select_060453A0:
    /* == Ultimate: camera == */
    /* view 2 (default chase) offset and pitch per mode, from the render setups. */
    /* The 1P setup goes through setup_select (below): a replay takes CCE's */
    /* framing, anything else view_1p. */
    .4byte camera_setup_select  /* was 060479D6, the 1P VDP1 setup */
.L_pool_060453A4:
    .4byte DAT_060454AC
.L_pool_060453A8:
    .4byte 0x06057C00
.L_pool_060453AC:
    .4byte DAT_060453EC
.L_pool_060453B0:
    .4byte 0x06057800
.L_fill_grey_gouraud_060453B4:
    .4byte fill_grey_gouraud
