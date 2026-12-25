/* saves_step: CCE's 06028576-060286EB
 * Loads the saves (load_saves) and shows the message that comes of it. A no to a question shows the
 * next one: 9 then 0A, 0B or 0C then 0D, 0E then 0F. Returns 1 when done. */
    .global saves_step
saves_step:
    tst r4, r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r11
    mov.l .L_saves_state_060285F4, r12
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_message_number_060285F0, r10
    bt/s .L_0602859C
    mov r11, r9
    mov.l .L_load_saves_060285F8, r3
    jsr @r3
    nop
    mov.b r0, @r10
    mov.b r11, @r12
.L_0602859C:
    mov.l .L_pool_060285D0, r8
    mov #0x1, r13
    mov.l .L_saves_message_new_06028600, r14
    mov.l .L_message_waits_060285FC, r5
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt/s .L_06028604
    mov.b @r14, r4
    cmp/eq #0x7, r0
    bf .L_060285B4
    bra .L_060286AA
    nop
.L_060285B4:
    cmp/eq #0xF, r0
    bt .L_06028690
    cmp/eq #0x18, r0
    bt .L_06028648
    bra .L_060286CA
    nop
    .balign 4
.L_system_status_060285C0:
    .4byte system_status
.L_memory_step_unused_060285C4:
    .4byte memory_step_unused
.L_state_ticks_060285C8:
    .4byte state_ticks
.L_cartridge_status_060285CC:
    .4byte cartridge_status
.L_pool_060285D0:
    .4byte main_clear_vblank_routines
.L_pool_060285D4:
    .4byte main_leave_game
.L_clear_choices_060285D8:
    .4byte clear_choices
.L_answer_yes_060285DC:
    .4byte answer_yes
.L_tries_060285E0:
    .4byte tries
.L_format_system_memory_060285E4:
    .4byte format_system_memory
.L_format_cartridge_060285E8:
    .4byte format_cartridge
.L_save_device_status_060285EC:
    .4byte save_device_status
.L_message_number_060285F0:
    .4byte message_number
.L_saves_state_060285F4:
    .4byte saves_state
.L_load_saves_060285F8:
    .4byte load_saves
.L_message_waits_060285FC:
    .4byte message_waits
.L_saves_message_new_06028600:
    .4byte saves_message_new
.L_06028604:
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt .L_0602862E
    cmp/eq #0x8, r0
    bt .L_06028636
    cmp/eq #0x9, r0
    bt .L_0602863E
    cmp/eq #0xB, r0
    bt .L_0602863E
    cmp/eq #0xC, r0
    bt .L_0602863E
    cmp/eq #0xE, r0
    bt .L_0602863E
    cmp/eq #0x10, r0
    bt .L_06028636
    cmp/eq #0x11, r0
    bt .L_06028636
    cmp/eq #0x12, r0
    bt .L_06028636
    bra .L_0602862E
    nop
.L_0602862E:
    mov #0x7, r2
    mov.b r2, @r12
    bra .L_06028644
    mov.b r11, @r5
.L_06028636:
    mov #0x7, r2
    mov.b r13, @r5
    bra .L_06028644
    mov.b r2, @r12
.L_0602863E:
    mov #0x18, r2
    mov.b r13, @r5
    mov.b r2, @r12
.L_06028644:
    bra .L_060286CA
    mov.b r13, @r14
.L_06028648:
    mov.l .L_message_step_060286E0, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0602868C
    mov.l .L_answer_yes_060286E4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06028660
    mov #0x7, r1
    bra .L_060286CA
    mov.b r1, @r12
.L_06028660:
    mov.b @r10, r0
    cmp/eq #0x9, r0
    bt/s .L_06028678
    mov #0xF, r4
    cmp/eq #0xB, r0
    bt .L_0602867E
    cmp/eq #0xC, r0
    bt .L_0602867E
    cmp/eq #0xE, r0
    bt .L_06028684
    bra .L_06028686
    nop
.L_06028678:
    mov #0xA, r1
    bra .L_06028686
    mov.b r1, @r10
.L_0602867E:
    mov #0xD, r0
    bra .L_06028686
    mov.b r0, @r10
.L_06028684:
    mov.b r4, @r10
.L_06028686:
    mov.b r13, @r14
    bra .L_060286CA
    mov.b r4, @r12
.L_0602868C:
    bra .L_060286CA
    mov.b r11, @r14
.L_06028690:
    mov.l .L_message_step_060286E0, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_060286A6
    mov.l .L_pool_060286E8, r3
    jsr @r3
    mov #0x1, r4
    jsr @r8
    nop
    mov #0x1, r9
.L_060286A6:
    bra .L_060286CA
    mov.b r11, @r14
.L_060286AA:
    mov.b @r5, r3
    tst r3, r3
    bf .L_060286B8
    jsr @r8
    nop
    bra .L_060286CA
    mov r13, r9
.L_060286B8:
    mov.l .L_message_step_060286E0, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_060286C8
    jsr @r8
    nop
    mov r13, r9
.L_060286C8:
    mov.b r11, @r14
.L_060286CA:
    mov r9, r0
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_message_step_060286E0:
    .4byte message_step
.L_answer_yes_060286E4:
    .4byte answer_yes
.L_pool_060286E8:
    .4byte main_leave_game
