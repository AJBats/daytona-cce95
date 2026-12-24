/* CMVDATA.BIN, the tables the race program drives, flips and films by. The race loads it at 002DC000
 * (race_start) and finds each table by its label, tuning_<label> (tools/tuning_syms.py). */
    .text
    .global tables
tables:
    .include "src/tuning/cars.s"
    .include "src/tuning/flips.s"
    .include "src/tuning/record_pictures.s"
    .include "src/tuning/attract_scripts.s"
    .include "src/tuning/ending_scripts.s"
    .include "src/tuning/torque_curves.s"
    .include "src/tuning/turns.s"
    .include "src/tuning/record_lists.s"
    .include "src/tuning/attract_shots.s"
    .include "src/tuning/ending_shots.s"
    .global program_end
program_end:
