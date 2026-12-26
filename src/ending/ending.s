/* The ending program, its files in order. */
    .include "src/memory.s"
    .include "src/shared.s"
    .include "src/ending/memory.s"
    .include "src/ending/names.s"
    .text
    .include "src/ending/ending/ending_frame.s"
    .include "src/ending/ending/put_piece.s"
    .include "src/ending/ending/clear_words.s"
    .include "src/ending/ending/skip_credits.s"
    .include "src/ending/screen/setup_screen.s"
    .include "src/ending/fade/fade_step.s"
    .include "src/ending/fade/start_fade_in.s"
    .include "src/ending/fade/write_fade.s"
    .include "src/ending/screen/set_window.s"
    .include "src/ending/screen/set_nbg0_maps.s"
    .include "src/ending/screen/set_nbg1_maps.s"
    .include "src/ending/screen/set_nbg2_maps.s"
    .include "src/ending/screen/set_nbg3_maps.s"
    .include "src/ending/screen/set_nbg0_scroll.s"
    .include "src/ending/screen/set_nbg1_scroll.s"
    .include "src/ending/ending/fill_nbg0_row.s"
    .include "src/ending/ending/fill_nbg1_row.s"
    .include "src/ending/runtime/modulo.s"
    .include "src/ending/asm/DAT_06028960.s"
    .global program_end
program_end:
    /* Its variables come straight after it in memory. What is from here on is not in the file. */
    .balign 4
program_ram:
