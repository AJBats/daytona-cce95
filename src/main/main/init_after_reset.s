/* init_after_reset: CCE's 06005394-060053E5
 * The part of the start that A+B+C+Start runs again: VDP1 and VDP2, the text, the program flags,
 * the tasks, the VBlank routines, the sound driver and its first sounds. */
    .global init_after_reset
init_after_reset:
    mov.l r14, @-r15
    mov #0x7, r3
    mov.l .L_init_vdp1_06005424, r2
    sts.l pr, @-r15
    mov.l .L_boot_step_06005414, r14
    jsr @r2
    mov.l r3, @r14
    mov.l .L_init_vdp2_0600544C, r1
    jsr @r1
    nop
    mov.l .L_init_text_06005450, r3
    jsr @r3
    mov #0x0, r4
    mov #0x8, r2
    mov.l .L_reset_program_flags_06005454, r3
    jsr @r3
    mov.l r2, @r14
    mov.l .L_tasks_init_06005458, r1
    jsr @r1
    nop
    mov.l .L_clear_vblank_routines_0600545C, r2
    mov #0x9, r3
    jsr @r2
    mov.l r3, @r14
    mov.l .L_start_sound_driver_06005460, r3
    mov #0xA, r1
    jsr @r3
    mov.l r1, @r14
    mov.l .L_load_sounds_06005464, r3
    mov #0xB, r2
    mov.l r2, @r14
    jsr @r3
    mov #0x0, r4
    mov #0xC, r2
    mov.l .L_soft_reset_on_06005468, r1
    mov #0x1, r3
    mov.l r2, @r14
    mov.b r3, @r1
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
