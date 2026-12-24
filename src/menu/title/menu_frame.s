/* menu_frame: CCE's 06028000-0602858F
 * The menu program's step, called by the main program: first call loads TITLED.BIN and sets up the
 * screen, then by title_state: logo slides (0-2), wait for Start (3), flash (4), fade (5-6), the
 * menu itself (7), leave (8). Returns what to run next, menu_result. */

/* Ultimate, menu_title:
 * DUSA's title on the main menu's press-start page (docs/attract.md, "The menu's press-start
 * page").
 *
 * The menu's title states (SLCT 06028000, state byte 060418A2): 0 goes to
 * the press-start page (3), drawing its Press Start Button (06034CC2); 3
 * waits for Start, 600 frames at most; 4 blinks the text, then goes on to
 * the main menu (5, which sets it up with 0602A800, then 6 and 7) after
 * Start, or fades out (8) and leaves (06005876, then 06005FC8) after the
 * timeout. B on the main menu comes back to state 0. Each of these calls
 * is the only use of its literal, so the three go to src/menu_title.c's
 * entries, in TITLED.BIN's tail (tools/menu_title.py), which put DUSA's
 * title up, take it down for the main menu, and give the VBlank handler
 * back as the menu leaves; each then makes the call it replaced.
 */

/* Ultimate, car_pictures:
 * Car select shows a car on DUSA's body, in the livery of the gearbox under the cursor: the Gallop
 * for the Hornet (car 1) and the secret car 9, and a '95 car's own (docs/liveries.md); left/right
 * on a car with a choice flips it between DUSA's body and CCE's car (docs/car_select.md).
 *
 * tools/car_pictures.py puts the Gallop's picture and the code in the
 * car-select screen files (loaded at 0x250000), in the secret car's
 * picture's place; the code's entries are 0x2BA000 (the picture), 0x2BA004
 * (gearbox moves), 0x2BA008 and 0x2BA00C (players 1 and 2 on the car list).
 * The picture routine (0602F83E) switches on the player's car (002FC230 +
 * player, from 0) through the table at 0602F900; case 8 (0602FA06) now
 * jumps to the code and cases 0-7 share it (the code goes on to each car's
 * own case, as CCE had them, for CCE's pictures). 0602FAE6 draws a
 * player's gearbox cursor after every move and when the cursor first
 * shows. 0602EE2C and 0602F1D2 are each player's car list input, where it
 * tests up.
 */

    .global menu_frame
menu_frame:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060280F4, r8
    mov.l .L_title_state_060280F8, r12
    bf/s .L_0602801E
    mov #0x0, r14
    bra .L_0602821C
    nop
.L_0602801E:
    mov.l .L_pool_060280FC, r4
    mov.b @r4, r1
    tst r1, r1
    bt .L_0602802A
    mov.b r14, @r8
    mov.b r14, @r4
.L_0602802A:
    mov.l .L_pool_06028100, r3
    jsr @r3
    nop
    mov.l .L_pool_06028104, r2
    jsr @r2
    nop
    mov.l .L_clear_variables_06028108, r3
    jsr @r3
    nop
    mov.l .L_pool_0602810C, r11
    mov.b @r11, r2
    tst r2, r2
    bf .L_0602804A
    mov.l .L_find_save_devices_06028110, r3
    jsr @r3
    nop
.L_0602804A:
    mov.l .L_pool_06028114, r1
    jsr @r1
    nop
    mov.l .L_menu_result_06028118, r3
    mov.l .L_save_output_setting_0602811C, r2
    jsr @r2
    mov.l r14, @r3
    mov.l .L_pool_06028120, r4
    mov.l .L_pool_06028124, r3
    mov.l .L_pool_06028128, r2
    mov.w r4, @r3
    mov.w r4, @r2
    mov.l .L_pool_0602812C, r1
    mov.l .L_fade_state_06028130, r3
    mov.w r4, @r1
    mov.b r14, @r3
    mov.w .L_wpool_060280F2, r2
    mov.l .L_fade_level_06028134, r0
    mov.w r2, @r0
    mov.l .L_DAT_06053982_06028138, r1
    mov.b r14, @r1
    mov.l .L_DAT_06053984_0602813C, r3
    mov.w r14, @r3
    mov.l .L_DAT_06053988_06028140, r2
    mov #0x3, r3
    mov.l .L_mode_fade_speed_06028148, r0
    mov.b r14, @r2
    mov.l .L_DAT_0605398A_06028144, r1
    mov.w r14, @r1
    mov.w r3, @r0
    mov #0xA, r1
    mov.l .L_DAT_0605398E_0602814C, r2
    mov.b r14, @r2
    mov.l .L_DAT_06053990_06028150, r3
    mov.w r14, @r3
    mov.l .L_DAT_06053992_06028154, r0
    mov.w r1, @r0
    mov.l .L_DAT_06053996_06028158, r2
    mov.w r14, @r2
    mov.l .L_DAT_06053994_0602815C, r3
    mov.w r14, @r3
    mov.l .L_menu_state_06028160, r1
    mov.b r14, @r1
    mov.l .L_pool_06028164, r3
    jsr @r3
    mov r14, r4
    mov.l .L_pool_06028168, r10
    mov.l .L_pool_0602816C, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_060280BE
    mov.l .L_pool_06028170, r1
    mov r14, r0
    mov.l .L_pool_06028174, r4
    mov.b r14, @r1
    mov.b r0, @(1, r4)
    mov.b r0, @r4
    mov.b r0, @r10
.L_060280BE:
    mov.l .L_init_options_06028178, r3
    jsr @r3
    nop
    mov.l .L_set_records_page_0602817C, r2
    jsr @r2
    nop
    mov.l .L_link_player_06028180, r3
    jsr @r3
    nop
    mov.l .L_pool_06028184, r2
    mov.b r0, @r2
    mov.b @r11, r1
    tst r1, r1
    bt .L_060280DE
    mov #0x4, r3
    mov.b r3, @r10
.L_060280DE:
    mov.b @r10, r0
    cmp/eq #0x4, r0
    bf .L_060280E8
    mov #0x1, r2
    mov.b r2, @r8
.L_060280E8:
    mov.l .L_pool_06028188, r13
    mov.b @r11, r3
    tst r3, r3
    bra .L_0602818C
    nop
.L_wpool_060280F2:
    .2byte 0xFF01
    .balign 4
.L_pool_060280F4:
    .4byte 0x002FD5BE
.L_title_state_060280F8:
    .4byte title_state
.L_pool_060280FC:
    .4byte main_menu_start_over
.L_pool_06028100:
    .4byte main_init_vdp2
.L_pool_06028104:
    .4byte main_clear_vblank_routines
.L_clear_variables_06028108:
    .4byte clear_variables
.L_pool_0602810C:
    .4byte main_xband_on
.L_find_save_devices_06028110:
    .4byte find_save_devices
.L_pool_06028114:
    .4byte main_clear_vdp1_screen
.L_menu_result_06028118:
    .4byte menu_result
.L_save_output_setting_0602811C:
    .4byte save_output_setting
.L_pool_06028120:
    .4byte 0x0000FF01
.L_pool_06028124:
    .4byte 0x25F80114
.L_pool_06028128:
    .4byte 0x25F80116
.L_pool_0602812C:
    .4byte 0x25F80118
.L_fade_state_06028130:
    .4byte fade_state
.L_fade_level_06028134:
    .4byte fade_level
.L_DAT_06053982_06028138:
    .4byte DAT_06053982
.L_DAT_06053984_0602813C:
    .4byte DAT_06053984
.L_DAT_06053988_06028140:
    .4byte DAT_06053988
.L_DAT_0605398A_06028144:
    .4byte DAT_0605398A
.L_mode_fade_speed_06028148:
    .4byte mode_fade_speed
.L_DAT_0605398E_0602814C:
    .4byte DAT_0605398E
.L_DAT_06053990_06028150:
    .4byte DAT_06053990
.L_DAT_06053992_06028154:
    .4byte DAT_06053992
.L_DAT_06053996_06028158:
    .4byte DAT_06053996
.L_DAT_06053994_0602815C:
    .4byte DAT_06053994
.L_menu_state_06028160:
    .4byte menu_state
.L_pool_06028164:
    .4byte main_set_frame_rate
.L_pool_06028168:
    .4byte 0x002FC233
.L_pool_0602816C:
    .4byte 0x002FC232
.L_pool_06028170:
    .4byte 0x002FC22F
.L_pool_06028174:
    .4byte 0x002FC230
.L_init_options_06028178:
    .4byte init_options
.L_set_records_page_0602817C:
    .4byte set_records_page
.L_link_player_06028180:
    .4byte link_player
.L_pool_06028184:
    .4byte 0x002FD731
.L_pool_06028188:
    .4byte main_load_file
.L_0602818C:
    bf .L_0602819C
    mov.b @r8, r0
    cmp/eq #0x1, r0
    bt .L_0602819C
    mov.l .L_pool_06028268, r5
    mov.l .L_DAT_060410F4_0602826C, r4
    jsr @r13
    nop
.L_0602819C:
    bsr setup_vdp2
    nop
    bsr set_layer_priorities
    nop
    mov.l .L_pool_06028270, r11
    mov.b @r8, r0
    cmp/eq #0x0, r0
    bt .L_060281BC
    cmp/eq #0x1, r0
    bt .L_060281C6
    cmp/eq #0x2, r0
    bt .L_06028208
    cmp/eq #0x3, r0
    bt .L_06028216
    bra .L_0602821C
    nop
.L_060281BC:
    mov.l .L_start_fade_in_06028274, r2
    jsr @r2
    mov.b r14, @r12
    bra .L_0602821C
    nop
.L_060281C6:
    mov #0x7, r2
    mov.b r2, @r12
    /* == Ultimate: car_pictures == */
    mov.b @r10, r0  /* 0-4: ARC, TA, TWO_P, LINK, XBANDISE */
    mov #0x5, r1
    cmp/hs r1, r0
    bt .L_060281E4
    shll2 r0
    mov.l .L_DAT_06028278_060281E8, r1
    mov.l @(r0, r1), r4
    jsr @r13
    mov r11, r5
    mov.l .L_DAT_0602FA84_060281EC, r4
    mov.l .L_pool_060281F0, r5
    jsr @r13
    nop
.L_060281E4:
    bra .L_0602821C
    nop
    .balign 4
.L_DAT_06028278_060281E8:
    .4byte DAT_06028278
.L_DAT_0602FA84_060281EC:
    .4byte DAT_0602FA84
.L_pool_060281F0:
    .4byte 0x060B0000
    mov r11, r5
    mov.l .L_DAT_0604111C_06028284, r4
    bra .L_06028200
    mov r11, r5
    mov.l .L_DAT_06041128_06028288, r4
    mov r11, r5
.L_06028200:
    jsr @r13
    nop
    bra .L_0602821C
    nop
.L_06028208:
    mov.l .L_DAT_06041138_0602828C, r4
    mov #0x7, r3
    mov.b r3, @r12
    jsr @r13
    mov r11, r5
    bra .L_0602821C
    nop
.L_06028216:
    mov.l .L_start_fade_in_06028274, r3
    jsr @r3
    mov.b r14, @r12
.L_0602821C:
    mov.l .L_DAT_06052A16_06028290, r9
    mov.l .L_DAT_06052A1A_06028294, r10
    mov.l .L_DAT_06052A18_06028298, r11
    mov.l .L_menu_ticks_0602829C, r13
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt/s .L_060282A0
    mov #0x2, r4
    cmp/eq #0x1, r0
    bt .L_060282CE
    cmp/eq #0x2, r0
    bt .L_06028322
    cmp/eq #0x3, r0
    bf .L_0602823C
    bra .L_0602837C
    nop
.L_0602823C:
    cmp/eq #0x4, r0
    bf .L_06028244
    bra .L_0602842A
    nop
.L_06028244:
    cmp/eq #0x5, r0
    bf .L_0602824C
    bra .L_0602848C
    nop
.L_0602824C:
    cmp/eq #0x6, r0
    bf .L_06028254
    bra .L_060284E4
    nop
.L_06028254:
    cmp/eq #0x7, r0
    bf .L_0602825C
    bra .L_0602850C
    nop
.L_0602825C:
    cmp/eq #0x8, r0
    bf .L_06028264
    bra .L_06028516
    nop
.L_06028264:
    bra .L_0602853A
    nop
    .balign 4
.L_pool_06028268:
    .4byte 0x00220000
.L_DAT_060410F4_0602826C:
    .4byte DAT_060410F4
.L_pool_06028270:
    .4byte 0x00250000
.L_start_fade_in_06028274:
    .4byte start_fade_in
DAT_06028278:
    .4byte DAT_06041100
    .4byte DAT_06041108
    .4byte DAT_06041110
.L_DAT_0604111C_06028284:
    .4byte DAT_0604111C
.L_DAT_06041128_06028288:
    .4byte DAT_06041128
.L_DAT_06041138_0602828C:
    .4byte DAT_06041138
.L_DAT_06052A16_06028290:
    .4byte DAT_06052A16
.L_DAT_06052A1A_06028294:
    .4byte DAT_06052A1A
.L_DAT_06052A18_06028298:
    .4byte DAT_06052A18
.L_menu_ticks_0602829C:
    .4byte menu_ticks
.L_060282A0:
    mov.b @r8, r1
    tst r1, r1
    bt .L_060282C2
    mov #0x7, r3
    mov.l .L_clear_layers_060283AC, r2
    jsr @r2
    mov.b r3, @r12
    mov.l .L_pool_060283B0, r1
    mov.w .L_wpool_060283A4, r3
    mov.w r14, @r1
    mov.l .L_pool_060283B4, r2
    mov.w r3, @r2
    mov.l .L_draw_modes_060283B8, r3
    jsr @r3
    nop
    bra .L_0602853A
    nop
.L_060282C2:
    mov.l .L_pool_060283BC, r3
    jsr @r3
    nop
    mov #0x3, r1
    bra .L_0602853A
    mov.b r1, @r12
.L_060282CE:
    mov.w @r10, r2
    add #0x14, r2
    mov.w r2, @r10
    mov.w @r10, r3
    cmp/pz r3
    bf .L_06028304
    mov #0x0, r5
    mov.l .L_set_nbg0_scroll_060283C0, r3
    mov.w r14, @r10
    mov.b r4, @r12
    jsr @r3
    mov.w @r11, r4
    mov #0x0, r5
    mov.l .L_setup_window_060283C4, r2
    mov.w .L_wpool_060283A6, r7
    mov.w @r11, r3
    mov.w .L_wpool_060283A8, r6
    sub r3, r6
    jsr @r2
    mov r5, r4
    mov #-0x28, r1
    mov.w @r11, r3
    mov.l .L_DAT_06052A1C_060283C8, r2
    mov.w r3, @r2
    mov.w r1, @r10
    bra .L_0602853A
    mov.b r14, @r9
.L_06028304:
    mov.w @r10, r3
    mov #0x0, r5
    mov.w @r11, r2
    sub r3, r2
    mov.w r2, @r11
    mov.l .L_set_nbg0_scroll_060283C0, r3
    jsr @r3
    mov.w @r11, r4
    mov.w .L_wpool_060283A6, r7
    mov #0x0, r5
    mov.w @r11, r3
    mov.w .L_wpool_060283A8, r6
    sub r3, r6
    bra .L_06028372
    mov r5, r4
.L_06028322:
    mov.w @r11, r4
    mov.l .L_DAT_06052A1C_060283C8, r3
    mov.w @r3, r2
    cmp/ge r2, r4
    bf .L_06028338
    mov #-0x28, r1
    mov.w r1, @r10
    mov.b @r9, r2
    add #0x1, r2
    bra .L_06028346
    mov.b r2, @r9
.L_06028338:
    cmp/pl r4
    bt .L_06028346
    mov #0x28, r1
    mov.w r1, @r10
    mov.b @r9, r2
    add #0x1, r2
    mov.b r2, @r9
.L_06028346:
    mov.w @r10, r3
    mov.w @r11, r1
    add r3, r1
    mov.w r1, @r11
    mov.b @r9, r0
    cmp/eq #0x8, r0
    bf .L_0602835E
    bsr draw_press_start
    mov.w r14, @r11
    mov #0x3, r3
    mov.b r3, @r12
    mov.w r14, @r13
.L_0602835E:
    mov #0x0, r5
    mov.l .L_set_nbg0_scroll_060283C0, r2
    jsr @r2
    mov.w @r11, r4
    mov #0x0, r5
    mov.w .L_wpool_060283A6, r7
    mov #0x0, r4
    mov.w @r11, r3
    mov.w .L_wpool_060283A8, r6
    sub r3, r6
.L_06028372:
    mov.l .L_setup_window_060283C4, r2
    jsr @r2
    nop
    bra .L_0602853A
    nop
.L_0602837C:
    mov.w @r13, r2
    add #0x1, r2
    mov.w r2, @r13
    mov.w @r13, r3
    mov.w .L_wpool_060283AA, r2
    extu.w r3, r3
    cmp/gt r2, r3
    bf .L_060283D8
    mov.l .L_DAT_0605294C_060283CC, r1
    mov #0x4, r3
    mov.l .L_DAT_06053970_060283D4, r2
    mov #0xA, r0
    mov.b r4, @r1
    mov.b r14, @r8
    mov.b r3, @r12
    mov.l .L_mode_fade_speed_060283D0, r3
    mov.w r0, @r3
    mov.w r14, @r13
    bra .L_06028404
    mov.b r14, @r2
.L_wpool_060283A4:
    .2byte 0x1F00
.L_wpool_060283A6:
    .2byte 0x01E0
.L_wpool_060283A8:
    .2byte 0x02C0
.L_wpool_060283AA:
    .2byte 0x0258
    .balign 4
.L_clear_layers_060283AC:
    .4byte clear_layers
.L_pool_060283B0:
    .4byte 0x25F80108
.L_pool_060283B4:
    .4byte 0x25F8010A
.L_draw_modes_060283B8:
    .4byte draw_modes
    /* == Ultimate: menu_title == */
.L_pool_060283BC:
    .4byte 0x00242300  /* title_on, was 06034CC2 (state 0 to 3) */
.L_set_nbg0_scroll_060283C0:
    .4byte set_nbg0_scroll
.L_setup_window_060283C4:
    .4byte setup_window
.L_DAT_06052A1C_060283C8:
    .4byte DAT_06052A1C
.L_DAT_0605294C_060283CC:
    .4byte DAT_0605294C
.L_mode_fade_speed_060283D0:
    .4byte mode_fade_speed
.L_DAT_06053970_060283D4:
    .4byte DAT_06053970
.L_060283D8:
    mov.l .L_pool_060284B4, r3
    mov.w @(2, r3), r0
    mov.w .L_wpool_060284B0, r1
    extu.w r0, r0
    tst r1, r0
    bt .L_06028404
    mov.l .L_pool_060284B8, r2
    mov #0x3, r6
    mov #0x1, r5
    jsr @r2
    mov #0x0, r4
    mov #0x1, r3
    mov.l .L_DAT_0605294C_060284BC, r2
    mov #0x4, r1
    mov.l .L_mode_fade_speed_060284C0, r0
    mov.b r3, @r2
    mov.b r1, @r12
    mov #0xA, r3
    mov.w r3, @r0
    mov.w r14, @r13
    mov.l .L_DAT_06053970_060284C4, r3
    mov.b r14, @r3
.L_06028404:
    mov.l .L_DAT_0605398A_060284C8, r1
    mov.w @r1, r2
    tst r2, r2
    bf .L_06028416
    mov.l .L_start_mode_fade_out_060284CC, r3
    jsr @r3
    nop
    bra .L_0602853A
    nop
.L_06028416:
    mov.w @r1, r0
    cmp/eq #0x1F, r0
    bt .L_06028420
    bra .L_0602853A
    nop
.L_06028420:
    mov.l .L_start_mode_fade_in_060284D0, r2
    jsr @r2
    nop
    bra .L_0602853A
    nop
.L_0602842A:
    mov.l .L_DAT_0605398A_060284C8, r3
    mov.w @r3, r2
    tst r2, r2
    bf .L_0602843C
    mov.l .L_start_mode_fade_out_060284CC, r1
    jsr @r1
    nop
    bra .L_06028448
    nop
.L_0602843C:
    mov.w @r3, r0
    cmp/eq #0x1F, r0
    bf .L_06028448
    mov.l .L_start_mode_fade_in_060284D0, r1
    jsr @r1
    nop
.L_06028448:
    mov.w @r13, r3
    add #0x1, r3
    mov.w r3, @r13
    mov #0xA, r3
    mov.w @r13, r2
    extu.w r2, r2
    cmp/gt r3, r2
    bf .L_0602853A
    mov.w r14, @r13
    mov.l .L_DAT_06053970_060284C4, r1
    mov.b @r1, r2
    add #0x1, r2
    mov.b r2, @r1
    exts.b r2, r0
    cmp/eq #0x3, r0
    bf .L_0602853A
    mov.l .L_clear_layers_060284D4, r1
    jsr @r1
    nop
    mov.l .L_DAT_0605294C_060284BC, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0602847E
    mov #0x5, r1
    bra .L_06028488
    mov.b r1, @r12
.L_0602847E:
    mov.l .L_start_fade_out_060284D8, r2
    jsr @r2
    nop
    mov #0x8, r3
    mov.b r3, @r12
.L_06028488:
    bra .L_0602853A
    mov.w r14, @r13
.L_0602848C:
    mov.w @r13, r3
    add #0x1, r3
    mov.w r3, @r13
    mov #0xF, r3
    mov.w @r13, r2
    extu.w r2, r2
    cmp/ge r3, r2
    bf .L_0602853A
    mov.w .L_wpool_060284B2, r2
    mov.l .L_pool_060284DC, r1
    mov.w r2, @r1
    mov.l .L_pool_060284E0, r2
    jsr @r2
    nop
    mov.w r14, @r13
    mov #0x6, r3
    bra .L_0602853A
    mov.b r3, @r12
.L_wpool_060284B0:
    .2byte 0x0800
.L_wpool_060284B2:
    .2byte 0x1F00
    .balign 4
.L_pool_060284B4:
    .4byte main_pads
.L_pool_060284B8:
    .4byte main_play_sound
.L_DAT_0605294C_060284BC:
    .4byte DAT_0605294C
.L_mode_fade_speed_060284C0:
    .4byte mode_fade_speed
.L_DAT_06053970_060284C4:
    .4byte DAT_06053970
.L_DAT_0605398A_060284C8:
    .4byte DAT_0605398A
.L_start_mode_fade_out_060284CC:
    .4byte start_mode_fade_out
.L_start_mode_fade_in_060284D0:
    .4byte start_mode_fade_in
.L_clear_layers_060284D4:
    .4byte clear_layers
.L_start_fade_out_060284D8:
    .4byte start_fade_out
.L_pool_060284DC:
    .4byte 0x25F8010A
    /* == Ultimate: menu_title == */
.L_pool_060284E0:
    .4byte 0x00242308  /* title_menu, was 0602A800 (state 5) */
.L_060284E4:
    mov.w @r13, r1
    mov #0x18, r2
    add #0x1, r1
    mov.w r1, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/ge r2, r3
    bt .L_06028506
    mov.w @r13, r1
    mov #0x1F, r3
    extu.w r1, r1
    shlr r1
    sub r1, r3
    shll8 r3
    mov.l .L_pool_06028568, r1
    bra .L_0602853A
    mov.w r3, @r1
.L_06028506:
    mov #0x7, r3
    bra .L_0602853A
    mov.b r3, @r12
.L_0602850C:
    mov.l .L_mode_menu_0602856C, r1
    jsr @r1
    nop
    bra .L_0602853A
    nop
.L_06028516:
    mov #0x55, r2
    mov.w @r13, r1
    add #0x1, r1
    mov.w r1, @r13
    mov.w @r13, r3
    extu.w r3, r3
    cmp/gt r2, r3
    bf .L_0602853A
    mov.l .L_DAT_0605294C_06028570, r3
    mov.l .L_menu_result_06028574, r0
    mov.b @r3, r1
    mov.l .L_pool_06028578, r3
    extu.b r1, r1
    jsr @r3
    mov.l r1, @r0
    mov.l .L_pool_0602857C, r2
    jsr @r2
    nop
.L_0602853A:
    mov.l .L_fade_step_06028580, r2
    jsr @r2
    nop
    mov.l .L_course_picture_fade_step_06028584, r3
    jsr @r3
    nop
    mov.l .L_mode_fade_step_06028588, r2
    jsr @r2
    nop
    mov.l .L_third_fade_step_0602858C, r3
    jsr @r3
    nop
    mov.l .L_menu_result_06028574, r2
    lds.l @r15+, pr
    mov.l @r2, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_06028568:
    .4byte 0x25F8010A
.L_mode_menu_0602856C:
    .4byte mode_menu
.L_DAT_0605294C_06028570:
    .4byte DAT_0605294C
.L_menu_result_06028574:
    .4byte menu_result
    /* == Ultimate: menu_title == */
.L_pool_06028578:
    .4byte 0x00242310  /* title_leave, was 06005876 (state 8) */
.L_pool_0602857C:
    .4byte main_close_queued_files
.L_fade_step_06028580:
    .4byte fade_step
.L_course_picture_fade_step_06028584:
    .4byte course_picture_fade_step
.L_mode_fade_step_06028588:
    .4byte mode_fade_step
.L_third_fade_step_0602858C:
    .4byte third_fade_step
