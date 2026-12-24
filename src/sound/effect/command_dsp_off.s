/* command_dsp_off: CCE's 21D2-21DF
 * Command C: stops the effects. */
    .global command_dsp_off
command_dsp_off:
    bsr.w fade_out
    bsr.w clear_effect_memory
    bsr.w fade_in
    rts
