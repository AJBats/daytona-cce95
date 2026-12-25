/* start_sound_driver: CCE's 0600753C-0600765B
 * Loads the sound driver (SDDRVS.TSK), starts the sound CPU and sets the sound up. */
    .global start_sound_driver
start_sound_driver:
    mov.l r14, @-r15
    mov #0x1, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_pool_06007608, r13
.L_0600754A:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_0600754A
    mov.b r14, @r13
    mov #0x7, r2
    mov.l .L_pool_0600760C, r3
    mov.b r2, @r3
.L_0600755C:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0600755C
    mov.l .L_pool_06007610, r2
    mov #0x0, r12
    mov.l .L_pool_06007614, r5
    mov #0x2, r3
    mov.l .L_pool_06007618, r4
    mov.b r3, @r2
.L_06007570:
    mov.b r12, @r5
    add #-0x2, r4
    add #0x1, r5
    tst r4, r4
    mov.b r12, @r5
    bf/s .L_06007570
    add #0x1, r5
    mov.l .L_pool_06007614, r5
    mov.l .L_sddrvs_tsk_name_0600761C, r4
    mov.l .L_load_file_06007620, r3
    jsr @r3
    nop
    mov.l .L_sound_area_maps_06007624, r6
    mov.l @r6, r6
    mov.l .L_pool_06007628, r7
    mov.l .L_sound_area_map_sizes_0600762C, r5
    bra .L_0600759C
    mov #0x0, r4
.L_06007594:
    mov.b @r6+, r2
    add #0x1, r4
    mov.b r2, @r7
    add #0x1, r7
.L_0600759C:
    mov.l @r5, r3
    cmp/hs r3, r4
    bf .L_06007594
.L_060075A2:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_060075A2
    mov.b r14, @r13
    mov #0x6, r2
    mov.l .L_pool_0600760C, r3
    mov.b r2, @r3
.L_060075B4:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060075B4
    mov.l .L_pool_06007630, r3
    mov.b r12, @r3
    mov.w .L_wpool_06007604, r2
    mov.l .L_pool_06007634, r1
    mov.l .L_console_time_read_06007638, r0
    mov.b r2, @r1
    mov.b @r0, r2
    tst r2, r2
    bf .L_060075D2
    bra .L_060075D4
    mov #0x0, r0
.L_060075D2:
    mov.l .L_smpc_console_info_0600763C, r0
.L_060075D4:
    mov.l r0, @r15
    bsr set_sound_output
    mov r12, r4
    mov.l .L_pool_06007640, r2
    mov.l .L_pool_06007644, r3
    mov.l r2, @r3
    mov.w .L_wpool_06007606, r1
    mov.l .L_pool_06007648, r0
    mov.l .L_sound_on_0600764C, r2
    mov.l r1, @r0
    mov.b r14, @r2
    mov.l .L_cd_music_on_06007650, r3
    bsr reset_cd_volume
    mov.b r14, @r3
    mov.l .L_cd_fade_count_06007654, r2
    mov.b r12, @r2
    mov.l .L_cd_fade_level_06007658, r3
    mov.b r12, @r3
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06007604:
    .2byte 0x0080
.L_wpool_06007606:
    .2byte 0x0800
    .balign 4
.L_pool_06007608:
    .4byte SMPC_SF
.L_pool_0600760C:
    .4byte SMPC_COMREG
.L_pool_06007610:
    .4byte SOUND_CHIP + 0x400
.L_pool_06007614:
    .4byte SOUND_RAM
.L_pool_06007618:
    .4byte 0x0000B000
.L_sddrvs_tsk_name_0600761C:
    .4byte sddrvs_tsk_name
.L_load_file_06007620:
    .4byte load_file
.L_sound_area_maps_06007624:
    .4byte sound_area_maps
.L_pool_06007628:
    .4byte SOUND_MAPS
.L_sound_area_map_sizes_0600762C:
    .4byte sound_area_map_sizes
.L_pool_06007630:
    .4byte SOUND_WAITING
.L_pool_06007634:
    .4byte SOUND_PARTS_OFF
.L_console_time_read_06007638:
    .4byte console_time_read
.L_smpc_console_info_0600763C:
    .4byte smpc_console_info
.L_pool_06007640:
    .4byte 0x0007F000
.L_pool_06007644:
    .4byte SOUND_ENGINE + 0x18
.L_pool_06007648:
    .4byte SOUND_ENGINE + 0x1C
.L_sound_on_0600764C:
    .4byte sound_on
.L_cd_music_on_06007650:
    .4byte cd_music_on
.L_cd_fade_count_06007654:
    .4byte cd_fade_count
.L_cd_fade_level_06007658:
    .4byte cd_fade_level
