/* list_copy: ours, not in CCE
 * The VDP1 list's copy, in VBlank-IN, after VDP1 has finished the last frame if it can be soon.
 *
 * The copy writes over the commands VDP1 draws from, so what it hasn't drawn by then is missing from the frame: the
 * nearest things, the player's car first. The frame only changes at VBlank-OUT, 38 lines on, and the copy takes about
 * half of them. So when VDP1 is still drawing, this waits for it, until the last line that leaves the copy its time.
 * The master has nothing else to do then: wait_frame waits for VBlank-OUT.
 *
 * It doesn't wait on the link cable, where the CPU's slower DMA does the copy. */

    .balign 4
    /* == Ultimate: vdp1x == */
vdp1x_list_copy:
    mov.l .L_pool_vdp1x_edsr_at, r4
    mov.w @r4, r0
    tst #2, r0
    bf .L_vdp1x_drawn
    mov.l .L_pool_vdp1x_link_at, r1
    mov.b @(1, r1), r0
    tst r0, r0
    bf .L_vdp1x_late
    /* the lines the copy needs: one for each 205 slots of 8 bytes, and 4 */
    mov.l .L_pool_vdp1x_master_slots_at, r1
    mov.w @r1, r3
    mov.l .L_pool_vdp1x_slave_slots_at, r1
    mov.w @r1, r2
    add r2, r3
    mov.w .L_wpool_vdp1x_slave_first, r2
    sub r2, r3
    extu.w r3, r3
    shlr8 r3
    mov r3, r2
    shlr2 r2
    add r2, r3
    add #4, r3
    mov.w .L_wpool_vdp1x_lines, r2  /* VBlank's last line is 511; its first are 224 to 238 */
    sub r3, r2
    mov.l .L_pool_vdp1x_hv_at, r5
.L_vdp1x_wait:
    mov.w @(2, r5), r0  /* EXTEN: latches the counters */
    mov.w @(10, r5), r0  /* VCNT */
    extu.w r0, r0
    cmp/hs r2, r0
    bt .L_vdp1x_late
    mov #32, r1  /* a while: a read of VDP1 slows its drawing */
.L_vdp1x_pause:
    dt r1
    bf .L_vdp1x_pause
    mov.w @r4, r0
    tst #2, r0
    bt .L_vdp1x_wait
    bra .L_vdp1x_drawn
    nop
.L_vdp1x_late:
    mova .L_pool_vdp1x_count, r0  /* the frames cut short, for the debugger */
    mov.l @r0, r2
    add #1, r2
    mov.l r2, @r0
.L_vdp1x_drawn:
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
    .4byte VDP1_EDSR
.L_pool_vdp1x_link_at:
    .4byte main_link_state + 0x20000000
.L_pool_vdp1x_master_slots_at:
    .4byte THROUGH + RENDER_MASTER + 0x88
.L_pool_vdp1x_slave_slots_at:
    .4byte THROUGH + RENDER_SLAVE + 0x88
.L_pool_vdp1x_hv_at:
    .4byte VDP2_TVMD
.L_wpool_vdp1x_slave_first:
    .2byte 0x0C00
.L_wpool_vdp1x_lines:
    .2byte 512
    .balign 4
.L_pool_vdp1x_count:
    .4byte 0x00000000
.L_pool_vdp1x_race_block_at:
    .4byte main_race_block
.L_pool_vdp1x_copy_at:
    .4byte copy_commands_to_vram
    .balign 4
