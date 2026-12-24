/* command_effect: CCE's 2344-234B
 * Command 83: another effect. */
    .global command_effect
command_effect:
    clr.w d1
    move.b (a0)+, d3
    jmp set_effect(pc)
