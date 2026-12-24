/* endurance_entry: ours, not in CCE
 * The start of a race goes to Endurance's songs in the race block, when it's there. */

    .balign 4
    /* == Ultimate: endurance == */
endurance_endurance_entry:
    mov.l .L_pool_endurance_ee_block_at, r1
    mov.w @r1+, r2  /* the magic word */
    mov.w .L_wpool_endurance_ee_magic, r3
    cmp/eq r3, r2
    bf endurance_ee_plain
    add #4, r1  /* past the reflection's entry */
    jmp @r1
    nop
endurance_ee_plain:
    mov.l .L_pool_endurance_ee_song_at, r0
    jmp @r0
    nop
.L_wpool_endurance_ee_magic:
    .2byte 0x5232
    .balign 4
.L_pool_endurance_ee_block_at:
    .4byte main_race_block
.L_pool_endurance_ee_song_at:
    .4byte play_course_song
    .balign 4
