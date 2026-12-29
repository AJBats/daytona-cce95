/* send_sound_command: CCE's 0600784A-060078BB
 * Gives the sound driver the command at r4, in the first free of its eight places. r0 is the place. */
    .global send_sound_command
send_sound_command:
    mov.l r14, @-r15
    mov.l r12, @-r15
    mov #-0x1, r14
    mov.w .L_wpool_0600789A, r6
    mov.l .L_pool_060078B4, r5
.L_06007854:
    mov.b @r5, r2
    extu.b r2, r2
    tst r6, r2
    bf .L_06007854
    mov.l .L_pool_060078B8, r6
    mov #0x0, r1
    mov r1, r7
    mov #0x8, r5
    bra .L_0600788C
    mov #0x10, r12
.L_06007868:
    mov.b @r6, r2
    tst r2, r2
    bf .L_06007888
    mov r1, r5
.L_06007870:
    mov.b @r4+, r2
    add #0x2, r5
    mov.b r2, @r6
    extu.b r5, r3
    mov.b @r4+, r2
    add #0x1, r6
    mov.b r2, @r6
    cmp/ge r12, r3
    bf/s .L_06007870
    add #0x1, r6
    bra .L_06007892
    extu.b r7, r14
.L_06007888:
    add #0x10, r6
    add #0x1, r7
.L_0600788C:
    extu.b r7, r3
    cmp/ge r5, r3
    bf .L_06007868
.L_06007892:
    mov r14, r0
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
.L_wpool_0600789A:
    .2byte 0x0080
.L_wpool_0600789C:
    .2byte 0x0083
.L_wpool_0600789E:
    .2byte 0x0087
.L_wpool_060078A0:
    .2byte 0x0082
    .2byte 0xFFFF
    .balign 4
.L_goal_snd_name_060078A4:
    .4byte goal_snd_name
.L_letters_snd_name:
    .4byte letters_snd_name
.L_pool_060078A8:
    .4byte SOUND_TEST_RESULT
.L_pool_060078AC:
    .4byte SOUND_MAP_LOADED
.L_sound_area_map_sizes_060078B0:
    .4byte sound_area_map_sizes
.L_pool_060078B4:
    .4byte SOUND_WAITING
.L_pool_060078B8:
    .4byte SOUND_COMMANDS
