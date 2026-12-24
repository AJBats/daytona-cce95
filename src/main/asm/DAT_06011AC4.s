/* DAT_06011AC4: CCE's 06011AC4-0601315B, data */
    .global DAT_06011AC4
DAT_06011AC4:
    .byte 0x00, 0x04, 0x00, 0x10, 0x00, 0x40, 0x01, 0x00
DAT_06011ACC:
    .byte 0x08, 0x20, 0x80, 0x00
    .asciz "SYS Version 2.20 1996-08-06"
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .asciz "GFS_SBL Version 2.10 1996-02-01"
DAT_06011B14:
    .byte 0x01, 0x43, 0x44, 0x30, 0x30, 0x31, 0x00, 0x00
DAT_06011B1C:
    .byte 0x2E, 0x00, 0xFF, 0xFF
DAT_06011B20:
    .byte 0x2E, 0x2E, 0x00, 0x00
    .balign 4
DAT_06011B24:
    .4byte drive_sectors_in
DAT_06011B28:
    .4byte drive_get_block
DAT_06011B2C:
    .4byte drive_start_copy
DAT_06011B30:
    .4byte drive_end_copy
    .space 32
    .balign 4
DAT_06011B54:
    .4byte copy_dma_ready
DAT_06011B58:
    .4byte copy_dma_start
DAT_06011B5C:
    .4byte copy_dma_done
    .4byte copy_cpu_dma0_ready
    .4byte copy_cpu_dma0_start
    .4byte copy_cpu_dma0_done
    .4byte copy_cpu_dma1_ready
    .4byte copy_cpu_dma1_start
    .4byte copy_cpu_dma1_done
    .4byte copy_words_ready
    .4byte copy_words_start
    .4byte copy_words_done
DAT_06011B84:
    .4byte interrupt_00
    .4byte interrupt_01
    .4byte interrupt_02
    .4byte interrupt_03
    .4byte interrupt_04
    .4byte interrupt_05
    .4byte interrupt_06
    .4byte interrupt_07
    .4byte interrupt_08
    .4byte interrupt_09
    .4byte interrupt_0a
    .4byte interrupt_0b
    .4byte interrupt_0c
    .4byte interrupt_0d
    .4byte interrupt_0e
    .4byte interrupt_0f
    .4byte interrupt_10
    .4byte interrupt_11
    .4byte interrupt_12
    .4byte interrupt_13
    .4byte interrupt_14
    .4byte interrupt_15
    .4byte interrupt_16
    .4byte interrupt_17
    .4byte interrupt_18
    .4byte interrupt_19
    .4byte interrupt_1a
    .4byte interrupt_1b
    .4byte interrupt_1c
    .4byte interrupt_1d
    .4byte interrupt_1e
    .4byte interrupt_1f
    .4byte interrupt_20
    .4byte interrupt_21
    .4byte interrupt_22
    .4byte interrupt_23
    .4byte interrupt_24
    .4byte interrupt_25
    .4byte interrupt_26
    .4byte interrupt_27
    .4byte interrupt_28
    .4byte interrupt_29
    .4byte interrupt_2a
    .4byte interrupt_2b
    .4byte interrupt_2c
    .4byte interrupt_2d
    .4byte interrupt_2e
    .4byte interrupt_2f
    .4byte interrupt_30
    .4byte interrupt_31
    .4byte interrupt_32
    .4byte interrupt_33
    .4byte interrupt_34
    .4byte interrupt_35
    .4byte interrupt_36
    .4byte interrupt_37
    .4byte interrupt_38
    .4byte interrupt_39
    .4byte interrupt_3a
    .4byte interrupt_3b
    .4byte interrupt_3c
    .4byte interrupt_3d
    .4byte interrupt_3e
    .4byte interrupt_3f
    .4byte interrupt_40
    .4byte interrupt_41
    .4byte interrupt_42
    .4byte interrupt_43
    .4byte interrupt_44
    .4byte interrupt_45
    .4byte interrupt_46
    .4byte interrupt_47
    .4byte interrupt_48
    .4byte interrupt_49
    .4byte interrupt_4a
    .4byte interrupt_4b
    .4byte interrupt_4c
    .4byte interrupt_4d
    .4byte interrupt_4e
    .4byte interrupt_4f
    .4byte interrupt_50
    .4byte interrupt_51
    .4byte interrupt_52
    .4byte interrupt_53
    .4byte interrupt_54
    .4byte interrupt_55
    .4byte interrupt_56
    .4byte interrupt_57
    .4byte interrupt_58
    .4byte interrupt_59
    .4byte interrupt_5a
    .4byte interrupt_5b
    .4byte interrupt_5c
    .4byte interrupt_5d
    .4byte interrupt_5e
    .4byte interrupt_5f
    .4byte interrupt_60
    .4byte interrupt_61
    .4byte interrupt_62
    .4byte interrupt_63
    .4byte interrupt_64
    .4byte interrupt_65
    .4byte interrupt_66
    .4byte interrupt_67
    .4byte interrupt_68
    .4byte interrupt_69
    .4byte interrupt_6a
    .4byte interrupt_6b
    .4byte interrupt_6c
    .4byte interrupt_6d
    .4byte interrupt_6e
    .4byte interrupt_6f
    .4byte interrupt_70
    .4byte interrupt_71
    .4byte interrupt_72
    .4byte interrupt_73
    .4byte interrupt_74
    .4byte interrupt_75
    .4byte interrupt_76
    .4byte interrupt_77
    .4byte interrupt_78
    .4byte interrupt_79
    .4byte interrupt_7a
    .4byte interrupt_7b
    .4byte interrupt_7c
    .4byte interrupt_7d
    .4byte interrupt_7e
    .4byte interrupt_7f
    .4byte interrupt_80
    .4byte interrupt_81
    .4byte interrupt_82
    .4byte interrupt_83
    .4byte interrupt_84
    .4byte interrupt_85
    .4byte interrupt_86
    .4byte interrupt_87
    .4byte interrupt_88
    .4byte interrupt_89
    .4byte interrupt_8a
    .4byte interrupt_8b
    .4byte interrupt_8c
    .4byte interrupt_8d
    .4byte interrupt_8e
    .4byte interrupt_8f
    .4byte interrupt_90
    .4byte interrupt_91
    .4byte interrupt_92
    .4byte interrupt_93
    .4byte interrupt_94
    .4byte interrupt_95
    .4byte interrupt_96
    .4byte interrupt_97
    .4byte interrupt_98
    .4byte interrupt_99
    .4byte interrupt_9a
    .4byte interrupt_9b
    .4byte interrupt_9c
    .4byte interrupt_9d
    .4byte interrupt_9e
    .4byte interrupt_9f
    .4byte interrupt_a0
    .4byte interrupt_a1
    .4byte interrupt_a2
    .4byte interrupt_a3
    .4byte interrupt_a4
    .4byte interrupt_a5
    .4byte interrupt_a6
    .4byte interrupt_a7
    .4byte interrupt_a8
    .4byte interrupt_a9
    .4byte interrupt_aa
    .4byte interrupt_ab
    .4byte interrupt_ac
    .4byte interrupt_ad
    .4byte interrupt_ae
    .4byte interrupt_af
    .4byte interrupt_b0
    .4byte interrupt_b1
    .4byte interrupt_b2
    .4byte interrupt_b3
    .4byte interrupt_b4
    .4byte interrupt_b5
    .4byte interrupt_b6
    .4byte interrupt_b7
    .4byte interrupt_b8
    .4byte interrupt_b9
    .4byte interrupt_ba
    .4byte interrupt_bb
    .4byte interrupt_bc
    .4byte interrupt_bd
    .4byte interrupt_be
    .4byte interrupt_bf
    .4byte interrupt_c0
    .4byte interrupt_c1
    .4byte interrupt_c2
    .4byte interrupt_c3
    .4byte interrupt_c4
    .4byte interrupt_c5
    .4byte interrupt_c6
    .4byte interrupt_c7
    .4byte interrupt_c8
    .4byte interrupt_c9
    .4byte interrupt_ca
    .4byte interrupt_cb
    .4byte interrupt_cc
    .4byte interrupt_cd
    .4byte interrupt_ce
    .4byte interrupt_cf
    .4byte interrupt_d0
    .4byte interrupt_d1
    .4byte interrupt_d2
    .4byte interrupt_d3
    .4byte interrupt_d4
    .4byte interrupt_d5
    .4byte interrupt_d6
    .4byte interrupt_d7
    .4byte interrupt_d8
    .4byte interrupt_d9
    .4byte interrupt_da
    .4byte interrupt_db
    .4byte interrupt_dc
    .4byte interrupt_dd
    .4byte interrupt_de
    .4byte interrupt_df
    .4byte interrupt_e0
    .4byte interrupt_e1
    .4byte interrupt_e2
    .4byte interrupt_e3
    .4byte interrupt_e4
    .4byte interrupt_e5
    .4byte interrupt_e6
    .4byte interrupt_e7
    .4byte interrupt_e8
    .4byte interrupt_e9
    .4byte interrupt_ea
    .4byte interrupt_eb
    .4byte interrupt_ec
    .4byte interrupt_ed
    .4byte interrupt_ee
    .4byte interrupt_ef
    .4byte interrupt_f0
    .4byte interrupt_f1
    .4byte interrupt_f2
    .4byte interrupt_f3
    .4byte interrupt_f4
    .4byte interrupt_f5
    .4byte interrupt_f6
    .4byte interrupt_f7
    .4byte interrupt_f8
    .4byte interrupt_f9
    .4byte interrupt_fa
    .4byte interrupt_fb
    .4byte interrupt_fc
    .4byte interrupt_fd
    .4byte interrupt_fe
    .4byte interrupt_ff
    /* Frames since the start. */
    .global frame_count
frame_count:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06011F88:
    .byte 0x00
    /* 1 when the main loop has finished a frame, 0 while it works. */
    .global frame_ready
frame_ready:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 1: do_soft_reset is to run. */
    .global soft_reset_asked
soft_reset_asked:
    .byte 0x00
    /* 0: do_soft_reset does nothing. */
    .global soft_reset_on
soft_reset_on:
    .byte 0x00, 0x00, 0x00
    /* How far the start has come, for looking at with a debugger. */
    .global boot_step
boot_step:
    .byte 0x00, 0x00, 0x00, 0x00
    /* Bit 0: vblank_out doesn't read the pads. */
    .global pads_off
pads_off:
    .byte 0x00
    /* 1: this VBlank shows a new frame. */
    .global frame_shown
frame_shown:
    .byte 0x00
    /* Set to 1 to wait; vblank_in clears it. */
    .global vblank_in_wait
vblank_in_wait:
    .byte 0x00
    /* The same for vblank_out. */
    .global vblank_out_wait
vblank_out_wait:
    .byte 0x00
    /* 1 a frame each VBlank, 2 each two; vblank_in's. */
    .global vblank_in_mode
vblank_in_mode:
    .byte 0x00
    /* The same, vblank_out's. */
    .global vblank_out_mode
vblank_out_mode:
    .byte 0x00, 0x00
    /* 0: run_vblank_routines does nothing. */
    .global vblank_routines_on
vblank_routines_on:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00
    /* VBlanks since the last frame. */
    .global ticks
ticks:
    .2byte 0x0000
    /* 1 or 2. */
    .global ticks_per_frame
ticks_per_frame:
    .2byte 0x0000
    /* Four addresses, 0 = free. */
    .global vblank_routines
vblank_routines:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 0 while a file is loading. */
    .global not_loading
not_loading:
    .2byte 0x0000
    /* The HIRQ flags when watch_cd_drive saw the disc changed. */
    .global cd_flags_at_change
cd_flags_at_change:
    .2byte 0x0000
    /* The file library's memory, for eight open files. */
    .global gfs_memory_area
gfs_memory_area:
    .space 4512
