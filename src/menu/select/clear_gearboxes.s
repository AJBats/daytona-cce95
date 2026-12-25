/* clear_gearboxes: CCE's 0602FE94-0602FF69
 * Clears player r4's gearbox choices. */
    .global clear_gearboxes
clear_gearboxes:
    mov.l r14, @-r15
    exts.b r4, r4
    mov.l .L_secret_cars_open_0602FF08, r3
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.b @r3, r14
    mov.l .L_DAT_0603F61C_0602FF0C, r0
    extu.b r14, r14
    mov.l .L_menu_state_0602FF10, r2
    shll2 r14
    mov.l @(r0, r14), r14
    bf/s .L_0602FF2A
    mov.b @r2, r13
    mov r13, r0
    cmp/eq #0xC, r0
    bt .L_0602FEBE
    mov r13, r0
    cmp/eq #0xD, r0
    bf .L_0602FEC2
.L_0602FEBE:
    bra .L_0602FEC4
    mov #0x32, r12
.L_0602FEC2:
    mov #0x4D, r12
.L_0602FEC4:
    mov r12, r6
    mov r13, r0
    cmp/eq #0xD, r0
    bf/s .L_0602FF14
    add #0x4, r6
    mov.l .L_pool_0602FEF4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602FF14
    mov #0x3F, r7
    mov r14, r5
    bra .L_0602FF40
    mov r12, r4
    .2byte 0xFFFF
    .balign 4
.L_draw_picture_0602FEE0:
    .4byte draw_picture
.L_pool_0602FEE4:
    .4byte MAP_NBG2
.L_pool_0602FEE8:
    .4byte SHARED_GEARBOX_1
.L_pool_0602FEEC:
    .4byte SELECT_AT_MAP
.L_pool_0602FEF0:
    .4byte SELECT_MT_MAP
.L_pool_0602FEF4:
    .4byte SHARED_MENU_PLAYER
.L_pool_0602FEF8:
    .4byte CHARS_TEXT
.L_pool_0602FEFC:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602FF00:
    .4byte LINKED_AT_MAP
.L_pool_0602FF04:
    .4byte LINKED_MT_MAP
.L_secret_cars_open_0602FF08:
    .4byte secret_cars_open
.L_DAT_0603F61C_0602FF0C:
    .4byte DAT_0603F61C
.L_menu_state_0602FF10:
    .4byte menu_state
.L_0602FF14:
    mov.w .L_wpool_06030028, r3
    mov #0x3F, r7
    mov.l .L_clear_box_06030030, r1
    mov r14, r5
    mov.l .L_pool_0603002C, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    jsr @r1
    mov r12, r4
    bra .L_0602FF60
    add #0x8, r15
.L_0602FF2A:
    mov r13, r0
    cmp/eq #0xD, r0
    bf .L_0602FF4A
    mov.l .L_pool_06030034, r1
    mov.b @r1, r3
    tst r3, r3
    bf .L_0602FF4A
    mov #0x3F, r7
    mov #0x50, r6
    mov r14, r5
    mov #0x4C, r4
.L_0602FF40:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra recolour_box
    mov.l @r15+, r14
.L_0602FF4A:
    mov #0x3F, r7
    mov.l .L_clear_box_06030030, r1
    mov #0x50, r6
    mov.w .L_wpool_06030028, r3
    mov r14, r5
    mov.l .L_pool_0603002C, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    jsr @r1
    mov #0x4C, r4
    add #0x8, r15
.L_0602FF60:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
