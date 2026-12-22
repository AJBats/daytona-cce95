/* clear_section_title: CCE's 0602F814-0602F81D
 * Takes the title of the sections' times off, at the end of the race. The name is a guess. */
    .global clear_section_title
clear_section_title:
    mov.l .L_pool_0602F8D0, r4
    mov #0x4, r6
    mov.l .L_clear_tiles_0602F8CC, r3
    jmp @r3
    mov #0x9, r5
