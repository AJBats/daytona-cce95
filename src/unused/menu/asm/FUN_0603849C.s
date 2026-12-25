/* FUN_0603849C: CCE's 0603849C-060384B3
 * Nothing in the program leads here. */
    .global FUN_0603849C
FUN_0603849C:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_060578A0_060384AC, r1
    bt .L_060384A8
    mov.l .L_library_date_text_060384B0, r1
.L_060384A8:
    rts
    mov.l r4, @r1
    .balign 4
.L_DAT_060578A0_060384AC:
    .4byte DAT_060578A0
.L_library_date_text_060384B0:
    .4byte library_date_text
