/* clear_far_memory: ours, not in CCE
 * The end of clear_race_memory and clear_more_memory: clears the variables that stand apart (src/race/ram.s). */
clear_far_memory:
    mov.l .L_clear_far_end, r1
    mov.w .L_clear_far_longs, r2
.L_clear_far_next:
    dt r2
    bf/s .L_clear_far_next
    mov.l r0, @-r1
    rts
    nop
.L_clear_far_longs:
    .2byte (race_far_ram_end - race_far_ram) / 4
    .balign 4
.L_clear_far_end:
    .4byte race_far_ram_end
