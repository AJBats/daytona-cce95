/* link_check_reset_button: CCE's 0600802E-06008097
 * With a link on, when the console's reset button is held: ends the link. */
    .global link_check_reset_button
link_check_reset_button:
    mov.l .L_reset_button_06008080, r1
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_06008058
    mov.l .L_link_error_06008084, r2
    mov #0x2, r4
    mov.w .L_wpool_0600805C, r3
    mov.w r4, @r2
    mov.l .L_xband_error_06008088, r0
    mov.w r3, @r0
    mov.l .L_xband_on_0600808C, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_06008052
    mov.l .L_xband_say_goodbye_06008090, r1
    jmp @r1
    nop
.L_06008052:
    mov.l .L_link_say_goodbye_06008094, r2
    jmp @r2
    nop
.L_06008058:
    rts
    nop
.L_wpool_0600805C:
    .2byte 0xFDA0
    .2byte 0xFFFF
    .balign 4
.L_pool_06008060:
    .4byte XBAND_END_CALL
.L_xband_call_data_06008064:
    .4byte xband_call_data
.L_pool_06008068:
    .4byte XBAND_CLOSE
.L_pool_0600806C:
    .4byte XBAND_LEAVE
.L_pool_06008070:
    .4byte SMPC_SF
.L_pool_06008074:
    .4byte SMPC_COMREG
.L_leave_game_06008078:
    .4byte leave_game
.L_pool_0600807C:
    .4byte XBAND_2FF4
.L_reset_button_06008080:
    .4byte reset_button
.L_link_error_06008084:
    .4byte link_error
.L_xband_error_06008088:
    .4byte xband_error
.L_xband_on_0600808C:
    .4byte xband_on
.L_xband_say_goodbye_06008090:
    .4byte xband_say_goodbye
.L_link_say_goodbye_06008094:
    .4byte link_say_goodbye
