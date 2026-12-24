/* DAT_0601315C: CCE's 0601315C-06013AF3, data */
    .global DAT_0601315C
DAT_0601315C:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* The queue's eight file handles. */
    .global queue_files
queue_files:
    .space 32
    /* 0 free, 1 loading, 2 opened. */
    .global queue_states
queue_states:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* Where each goes. */
    .global queue_addresses
queue_addresses:
    .space 32
    /* The queue's next place. */
    .global queue_next
queue_next:
    .byte 0x00, 0x00, 0x00, 0x00
    /* What gfs_step returned last; 0 when nothing is loading. */
    .global load_result
load_result:
    .byte 0x00, 0x00, 0x00, 0x00
    /* The file gfs_step is on. */
    .global load_file_now
load_file_now:
    .byte 0x00, 0x00, 0x00, 0x00
    /* 1 fading in, 2 out, 0 neither. */
    .global fade_state
fade_state:
    .2byte 0x0000
    .global fade_level
fade_level:
    .2byte 0x0000
    .global fade_speed
fade_speed:
    .byte 0x00, 0x00, 0x00, 0x00
    /* A byte a pad: what kind is plugged in. */
    .global pad_types
pad_types:
    .byte 0x00, 0x00, 0x00, 0x00
    /* The four bytes the console keeps for the games, as the SMPC gave them. */
    .global console_settings
console_settings:
    .byte 0x00, 0x00, 0x00, 0x00
    /* 1 when bit 9 of console_settings is set: stereo or mono, which is which is not checked. */
    .global console_sound_setting
console_sound_setting:
    .byte 0x00, 0x00, 0x00, 0x00
    /* Where pad_port_get left the pads' data: 8 bytes a port. */
    .global pad_port_data
pad_port_data:
    .space 48
DAT_06013200:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_06013208:
    .space 256
DAT_06013308:
    .byte 0x00, 0x00, 0x00, 0x00
    .global pad_repeat_counters
pad_repeat_counters:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .global pad_repeat_delays
pad_repeat_delays:
    .2byte 0x0000
DAT_06013328:
    .byte 0x00, 0x00, 0x00, 0x00
    /* Added to each character the text prints. */
    .global text_palette
text_palette:
    .byte 0x00, 0x00, 0x00, 0x00
    /* The record of the DMA for init_vdp1_list. */
    .global vdp1_list_dma
vdp1_list_dma:
    .space 32
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* The copy of the VDP1's TVMR. */
    .global vdp1_tvmr
vdp1_tvmr:
    .byte 0x00, 0x00, 0x00, 0x00
    /* The race runs as the attract. */
    .global is_attract
is_attract:
    .byte 0x00
    /* 1: a soft reset leaves the game; next_program sets it for BKUP and SLCT. */
    .global reset_leaves_game
reset_leaves_game:
    .byte 0x00
    /* 1: the menu program is to start over; menu_frame clears it. */
    .global menu_start_over
menu_start_over:
    .byte 0x00
    /* 1: the race was left from the pause menu. NAME.BIN then does without the name entry. */
    .global race_was_left
race_was_left:
    .byte 0x00
    /* 1: the race program is to show a replay. */
    .global is_replay
is_replay:
    .byte 0x00
    /* 1 to 4: which attract comes next. */
    .global attract_number
attract_number:
    .byte 0x00
    /* next_program sets 1 or 2 by what the menu returned. 2 is the developers' recording. */
    .global replay_kind
replay_kind:
    .2byte 0x0000
    /* The CD track to play. */
    .global cd_track
cd_track:
    .byte 0x00
    /* How often: 0Fh for ever. */
    .global cd_track_repeat
cd_track_repeat:
    .byte 0x00
    /* 0: play_sound does nothing. */
    .global sound_on
sound_on:
    .byte 0x00
    /* 0: no CD music starts. */
    .global cd_music_on
cd_music_on:
    .byte 0x00
    /* 1 fading in, 2 out, 0 neither. */
    .global cd_fade_state
cd_fade_state:
    .byte 0x00
    /* Frames since the last step. */
    .global cd_fade_count
cd_fade_count:
    .byte 0x00
    /* 0 to 6. */
    .global cd_fade_level
cd_fade_level:
    .byte 0x00
    /* load_sounds' r4. */
    .global sound_set
sound_set:
    .byte 0x00
    /* 1: the link goes over the modem. */
    .global xband_on
xband_on:
    .2byte 0x0000
    /* The word sent with the pads; FFFF ends the link. */
    .global link_send_value
link_send_value:
    .2byte 0x0000
    /* Why the link ended; 0 while all is well. */
    .global link_error
link_error:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013374:
    .space 32
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_0601339C:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_060133AC:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_060133B2:
    .2byte 0x0000
    /* What xband_step takes in, two records. */
    .global xband_records
xband_records:
    .space 32
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .global xband_repeat_counters
xband_repeat_counters:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 1: the pads are exchanged each frame. */
    .global link_on
link_on:
    .byte 0x00
    /* 1: the main loop runs link_step or xband_step. */
    .global link_mode_on
link_mode_on:
    .byte 0x00
    /* 0 or 1: which of the two consoles this is. */
    .global link_player
link_player:
    .2byte 0x0000
    /* The error the modem's call ends with. */
    .global xband_error
xband_error:
    .2byte 0x0000
    /* The link's record, shared by the two CPUs: who this is, how far the hello is, packet numbers,
     * the packets that came in. */
    .global link_state
link_state:
    .space 144
    /* Both consoles' pads and values this frame, 14h bytes each. */
    .global link_records
link_records:
    .space 32
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* The last four packets sent, 40h bytes each. */
    .global link_sent_packets
link_sent_packets:
    .space 256
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135B8:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135BC:
    .byte 0x00
DAT_060135BD:
    .byte 0x00, 0x00, 0x00
DAT_060135C0:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135C4:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135C8:
    .byte 0x00
DAT_060135C9:
    .byte 0x00
DAT_060135CA:
    .byte 0x00
DAT_060135CB:
    .byte 0x00
    /* The packet to send. */
    .global link_packet
link_packet:
    .byte 0x00, 0x00, 0x00, 0x00
    /* The packet's contents: pads, type, value. */
    .global link_pads_out
link_pads_out:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135E4:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135E8:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135EC:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135F0:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 44Eh after a divide by 0. */
    .global math_error
math_error:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060135FC:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013600:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013604:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013608:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0601360C:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013610:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013614:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013618:
    .byte 0x00
DAT_06013619:
    .byte 0x00
DAT_0601361A:
    .2byte 0x0000
    /* The HIRQ flags seen since they were last cleared. */
    .global cd_flags_seen
cd_flags_seen:
    .byte 0x00, 0x00, 0x00, 0x00
    /* Pointer to the file library's memory. */
    .global gfs_memory
gfs_memory:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 1 while a file is copied by the SCU's DMA. */
    .global dma_copying
dma_copying:
    .byte 0x00, 0x00, 0x00, 0x00
    /* 1 while the console's reset button is held. */
    .global reset_button
reset_button:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013630:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013634:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* 1 once the SMPC has given the time and the console's settings. */
    .global console_time_read
console_time_read:
    .byte 0x00
DAT_06013641:
    .byte 0x00
DAT_06013642:
    .byte 0x00
DAT_06013643:
    .byte 0x00
DAT_06013644:
    .2byte 0x0000
DAT_06013646:
    .byte 0x00
DAT_06013647:
    .byte 0x00
DAT_06013648:
    .2byte 0x0000
DAT_0601364A:
    .2byte 0x0000
DAT_0601364C:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013650:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013654:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013658:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0601365C:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013660:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013664:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013668:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0601366C:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013670:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013674:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013678:
    .byte 0x00
DAT_06013679:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_06013688:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0601368C:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
DAT_06013694:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_06013698:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_0601369C:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136A0:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136A4:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136A8:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136AC:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136B0:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136B4:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136B8:
    .byte 0x00, 0x00, 0x00, 0x00
DAT_060136BC:
    .byte 0x00
DAT_060136BD:
    .byte 0x00
DAT_060136BE:
    .byte 0x00
DAT_060136BF:
    .byte 0x00
DAT_060136C0:
    .byte 0x00
DAT_060136C1:
    .byte 0x00
DAT_060136C2:
    .byte 0x00
DAT_060136C3:
    .byte 0x00
DAT_060136C4:
    .byte 0x00
DAT_060136C5:
    .byte 0x00, 0x00, 0x00
    /* The status in the last command's answer. */
    .global cd_status
cd_status:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    /* The bytes left over after the CPU's DMA. */
    .global cpu_dma_rest
cpu_dma_rest:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    .global drive_state_now
drive_state_now:
    .byte 0x00, 0x00, 0x00, 0x00
    .global drive_sector_now
drive_sector_now:
    .byte 0x00, 0x00, 0x00, 0x00
    /* 0, or what went wrong with the disc. */
    .global cd_error
cd_error:
    .byte 0x00, 0x00, 0x00, 0x00
    /* Pointer to what is asked of the CD block. */
    .global cdr_memory
cdr_memory:
    .byte 0x00, 0x00, 0x00, 0x00
    /* 1: the next status is from after cd_play. */
    .global cd_was_played
cd_was_played:
    .byte 0x00, 0x00, 0x00, 0x00
    /* The routine of each of the 256 interrupts. */
    .global interrupt_routines
interrupt_routines:
    .space 1024
