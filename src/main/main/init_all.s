/* init_all: CCE's 06005308-06005393
 * Everything done once at the start: VDP1, the VBlank interrupts, the slave CPU, the CD, the pads,
 * work RAM cleared, then init_after_reset and the search for the modem. boot_step says how far it
 * came. */
    .global init_all
init_all:
    mov.l r14, @-r15
    mov #0x1, r3
    mov.l .L_unused_boot_flag_06005418, r2
    mov #0x0, r14
    mov.l .L_pool_0600541C, r4
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_boot_step_06005414, r13
    mov.l r3, @r13
    mov.b r14, @r2
    mov.w .L_wpool_0600540E, r3
    mov.w @r4, r1
    and r3, r1
    mov.w r1, @r4
    mov.l .L_pool_06005420, r1
    mov.l @r1, r0
    jsr @r0
    mov #0x1, r4
    mov.l .L_init_vdp1_06005424, r3
    jsr @r3
    nop
    mov.l .L_init_vblank_06005428, r2
    jsr @r2
    nop
    mov.l .L_start_slave_0600542C, r3
    jsr @r3
    nop
    mov #0x2, r2
    mov.l .L_init_files_06005430, r3
    jsr @r3
    mov.l r2, @r13
    mov #0x20, r1
    mov.l .L_init_pads_06005434, r3
    jsr @r3
    mov.l r1, @r13
    mov #0x3, r3
    mov.l .L_pool_0600543C, r5
    mov.l .L_frame_count_06005438, r2
    mov.l .L_pool_06005440, r4
    mov.l r14, @r2
    mov.l r3, @r13
.L_0600535A:
    add #-0x2, r4
    mov.l r14, @r5
    tst r4, r4
    add #0x4, r5
    mov.l r14, @r5
    bf/s .L_0600535A
    add #0x4, r5
    mov.l .L_pool_06005444, r5
    mov.w .L_wpool_06005410, r4
.L_0600536C:
    mov.l r14, @r5
    add #-0x2, r4
    add #0x4, r5
    tst r4, r4
    mov.l r14, @r5
    bf/s .L_0600536C
    add #0x4, r5
    mov #0x4, r3
    bsr init_after_reset
    mov.l r3, @r13
    mov.l .L_link_find_modem_06005448, r3
    mov #0x5, r1
    jsr @r3
    mov.l r1, @r13
    mov #0x6, r2
    mov.l r2, @r13
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
