/* list_copy: ours, not in CCE
 * The VDP1 list's copy, noting whether VDP1 had finished the last frame. */

    .balign 4
    /* == Ultimate: vdp1x == */
vdp1x_list_copy:
    mov.l .L_pool_vdp1x_edsr_at, r1
    mov.w @r1, r1
    mova .L_pool_vdp1x_count, r0
    mov #2, r2
    tst r2, r1  /* T: VDP1 still drawing the list this copy replaces */
    mov.l @r0, r2
    movt r1
    add r1, r2
    mov.l r2, @r0
    mov.l .L_pool_vdp1x_race_block_at, r1
    mov.b @r1, r0
    cmp/eq #0x52, r0
    bt/s vdp1x_list_go
    add #10, r1  /* the block's win_upload */
    mov.l .L_pool_vdp1x_copy_at, r1
vdp1x_list_go:
    jmp @r1
    nop
    nop  /* align */
    .balign 4
.L_pool_vdp1x_edsr_at:
    .4byte 0x25D00010
.L_pool_vdp1x_count:
    .4byte 0x00000000
.L_pool_vdp1x_race_block_at:
    .4byte main_race_block
.L_pool_vdp1x_copy_at:
    .4byte copy_commands_to_vram
    .balign 4
