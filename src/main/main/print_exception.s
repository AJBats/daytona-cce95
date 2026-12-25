/* print_exception: CCE's 06007E0E-06007EA3
 * Writes the name of exception r4 (0-2) and the address r5 it happened at on the screen. The three
 * cce_ routines come here; the crash screen's take their place once it is loaded. */
    .global print_exception
print_exception:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_display_on_06007E84, r3
    add #-0x8, r15
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    jsr @r3
    nop
    mov.l .L_colour_offset_off_06007E88, r2
    jsr @r2
    nop
    mov.l .L_print_text_06007E8C, r13
    mov.l .L_text_address_06007E90, r14
    mov.l @(4, r15), r0
    cmp/eq #0x0, r0
    bt .L_06007E3C
    cmp/eq #0x1, r0
    bt .L_06007E48
    cmp/eq #0x2, r0
    bt .L_06007E54
    bra .L_06007E62
    nop
.L_06007E3C:
    mov #0x9, r5
    jsr @r14
    mov #0x10, r4
    mov.l .L_illegal_command_text_06007E94, r4
    bra .L_06007E5E
    mov r0, r5
.L_06007E48:
    mov #0x9, r5
    jsr @r14
    mov #0x10, r4
    mov.l .L_illegal_slot_text_06007E98, r4
    bra .L_06007E5E
    mov r0, r5
.L_06007E54:
    mov #0x9, r5
    jsr @r14
    mov #0x10, r4
    mov r0, r5
    mov.l .L_address_error_text_06007E9C, r4
.L_06007E5E:
    jsr @r13
    nop
.L_06007E62:
    mov #0xA, r5
    jsr @r14
    mov #0x10, r4
    mov.l @r15, r4
    mov r0, r5
    mov.l .L_print_hex_06007EA0, r3
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_06007E78:
    .2byte 0x25F0
    .2byte 0xFFFF
    .balign 4
.L_load_file_06007E7C:
    .4byte load_file
.L_wait_vblank_in_06007E80:
    .4byte wait_vblank_in
.L_display_on_06007E84:
    .4byte display_on
.L_colour_offset_off_06007E88:
    .4byte colour_offset_off
.L_print_text_06007E8C:
    .4byte print_text
.L_text_address_06007E90:
    .4byte text_address
.L_illegal_command_text_06007E94:
    .4byte illegal_command_text
.L_illegal_slot_text_06007E98:
    .4byte illegal_slot_text
.L_address_error_text_06007E9C:
    .4byte address_error_text
.L_print_hex_06007EA0:
    .4byte print_hex
