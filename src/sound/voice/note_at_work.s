/* note_at_work: CCE's 40DC-40E3, data
 * The note that note_on and note_off work on: channel, key, strength (2 bytes) and the tone bank's
 * address. */
    .global note_at_work
note_at_work:
    .byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
