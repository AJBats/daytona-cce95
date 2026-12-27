/* clear_far_memory: ours, not in CCE
 * The end of clear_race_memory: clears the variables that stand apart (src/race/ram.s). The end of clear_more_memory
 * is clear_far_and_models, which clears the places of the course's models behind them too. */
clear_far_and_models:
    mov.w .L_clear_models_longs, r2
    mov.l .L_clear_models_end, r1
    bra .L_clear_far_next
    nop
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
.L_clear_models_longs:
    .2byte (race_model_ram_end - race_far_ram) / 4
    .balign 4
.L_clear_far_end:
    .4byte race_far_ram_end
.L_clear_models_end:
    .4byte race_model_ram_end
