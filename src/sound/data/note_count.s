/* note_count: CCE's 5FE8-5FED, data
 * The number of notes started, which a new slot gets as its age, and the mark that start checks at the
 * program's end. */
    .global note_count
note_count:
    .byte 0x00, 0x00
    .global end_mark
end_mark:
    .byte 0x53, 0x45, 0x47, 0x41
