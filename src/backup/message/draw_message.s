/* draw_message: CCE's 0602A818-0602AB2F
 * Draws message_number's picture in the middle of the screen, and yes and no if it is a question. */
    .global draw_message
draw_message:
    mov.l r14, @-r15
    mov #0x0, r3
    mov.w .L_wpool_0602A856, r5
    mov #0x40, r7
    mov.l .L_message_number_0602A85C, r2
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x1, r11
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov #0x68, r8
    mov.l .L_is_question_0602A858, r10
    mov r8, r9
    mov.b r3, @r10
    add #0x28, r9
    mov.b @r2, r0
    add #-0x1, r0
    mov #0x14, r1
    cmp/hs r1, r0
    bf .L_0602A84A
    bra .L_0602AA3C
    nop
.L_0602A84A:
    shll r0
    mov r0, r1
    mova DAT_0602A860, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_0602A856:
.L_wpool_0602A856:
    .2byte 0x0240
    .balign 4
.L_is_question_0602A858:
    .4byte is_question
.L_message_number_0602A85C:
    .4byte message_number
    .balign 4
DAT_0602A860:
    .2byte .L_0602A888 - .L_base_0602A856
    .2byte .L_0602A896 - .L_base_0602A856
    .2byte .L_0602A8A0 - .L_base_0602A856
    .2byte .L_0602A8AC - .L_base_0602A856
    .2byte .L_0602A8B6 - .L_base_0602A856
    .2byte .L_0602A8C4 - .L_base_0602A856
    .2byte .L_0602A8D2 - .L_base_0602A856
    .2byte .L_0602A8DC - .L_base_0602A856
    .2byte .L_0602A8E6 - .L_base_0602A856
    .2byte .L_0602A8F4 - .L_base_0602A856
    .2byte .L_0602A902 - .L_base_0602A856
    .2byte .L_0602A910 - .L_base_0602A856
    .2byte .L_0602A91E - .L_base_0602A856
    .2byte .L_0602A92C - .L_base_0602A856
    .2byte .L_0602A9F0 - .L_base_0602A856
    .2byte .L_0602A9FE - .L_base_0602A856
    .2byte .L_0602AA08 - .L_base_0602A856
    .2byte .L_0602AA16 - .L_base_0602A856
    .2byte .L_0602AA22 - .L_base_0602A856
    .2byte .L_0602AA30 - .L_base_0602A856
.L_0602A888:
    mov.l .L_pool_0602A948, r4
    mov.l .L_pool_0602A94C, r13
    mov.l .L_pool_0602A950, r3
    mov.l @r3, r6
    mov.w .L_wpool_0602A93C, r14
    bra .L_0602A938
    mov #0x78, r12
.L_0602A896:
    mov.l .L_pool_0602A954, r4
    mov.l .L_pool_0602A958, r13
    mov.l .L_pool_0602A95C, r3
    bra .L_0602AA0E
    nop
.L_0602A8A0:
    mov.l .L_pool_0602A960, r4
    mov.l .L_pool_0602A964, r13
    mov.l .L_pool_0602A968, r3
    mov.w .L_wpool_0602A93E, r14
    bra .L_0602A8CE
    mov.l @r3, r6
.L_0602A8AC:
    mov.l .L_pool_0602A96C, r4
    mov.l .L_pool_0602A970, r13
    mov.l .L_pool_0602A974, r3
    bra .L_0602AA0E
    nop
.L_0602A8B6:
    mov r5, r14
    mov.l .L_pool_0602A978, r4
    mov.l .L_pool_0602A97C, r13
    mov.l .L_pool_0602A980, r3
    mov.l @r3, r6
    bra .L_0602A938
    mov r9, r12
.L_0602A8C4:
    mov.l .L_pool_0602A984, r4
    mov.l .L_pool_0602A988, r13
    mov.l .L_pool_0602A98C, r3
    mov.l @r3, r6
    mov.w .L_wpool_0602A940, r14
.L_0602A8CE:
    bra .L_0602AA3C
    mov #0x18, r12
.L_0602A8D2:
    mov.l .L_pool_0602A990, r4
    mov.l .L_pool_0602A994, r13
    mov.l .L_pool_0602A998, r3
    bra .L_0602AA0E
    nop
.L_0602A8DC:
    mov.l .L_pool_0602A99C, r4
    mov.l .L_pool_0602A9A0, r13
    mov.l .L_pool_0602A9A4, r3
    bra .L_0602AA0E
    nop
.L_0602A8E6:
    mov r5, r14
    mov.l .L_pool_0602A9A8, r4
    mov.l .L_pool_0602A9AC, r13
    mov.l .L_pool_0602A9B0, r3
    mov.l @r3, r6
    bra .L_0602A938
    mov r8, r12
.L_0602A8F4:
    mov.l .L_pool_0602A9B4, r4
    mov.l .L_pool_0602A9B8, r13
    mov.l .L_pool_0602A9BC, r3
    mov.l @r3, r6
    mov.w .L_wpool_0602A942, r12
    bra .L_0602AA3C
    mov r5, r14
.L_0602A902:
    mov r5, r14
    mov.l .L_pool_0602A9C0, r4
    mov.l .L_pool_0602A9C4, r13
    mov.l .L_pool_0602A9C8, r3
    mov.l @r3, r6
    bra .L_0602A938
    mov r9, r12
.L_0602A910:
    mov.l .L_pool_0602A9CC, r4
    mov r5, r14
    mov.l .L_pool_0602A9D0, r13
    mov.l .L_pool_0602A9D4, r3
    mov.l @r3, r6
    bra .L_0602A938
    mov r9, r12
.L_0602A91E:
    mov.l .L_pool_0602A9D8, r4
    mov.l .L_pool_0602A9DC, r13
    mov.l .L_pool_0602A9E0, r3
    mov.w .L_wpool_0602A944, r12
    mov.l @r3, r6
    bra .L_0602AA3C
    mov r5, r14
.L_0602A92C:
    mov.l .L_pool_0602A9E4, r4
    mov r5, r14
    mov.l .L_pool_0602A9E8, r13
    mov r8, r12
    mov.l .L_pool_0602A9EC, r3
    mov.l @r3, r6
.L_0602A938:
    bra .L_0602AA3C
    mov.b r11, @r10
.L_wpool_0602A93C:
    .2byte 0x0250
.L_wpool_0602A93E:
    .2byte 0x01B0
.L_wpool_0602A940:
    .2byte 0x0218
.L_wpool_0602A942:
    .2byte 0x00E0
.L_wpool_0602A944:
    .2byte 0x0108
    .2byte 0xFFFF
    .balign 4
.L_pool_0602A948:
    .4byte 0x00240000
.L_pool_0602A94C:
    .4byte 0x00247DC4
.L_pool_0602A950:
    .4byte 0x00247DC0
.L_pool_0602A954:
    .4byte 0x00240000
.L_pool_0602A958:
    .4byte 0x00244BC4
.L_pool_0602A95C:
    .4byte 0x00244BC0
.L_pool_0602A960:
    .4byte 0x00240000
.L_pool_0602A964:
    .4byte 0x00242744
.L_pool_0602A968:
    .4byte 0x00242740
.L_pool_0602A96C:
    .4byte 0x00240000
.L_pool_0602A970:
    .4byte 0x00243D04
.L_pool_0602A974:
    .4byte 0x00243D00
.L_pool_0602A978:
    .4byte 0x00240000
.L_pool_0602A97C:
    .4byte 0x00247844
.L_pool_0602A980:
    .4byte 0x00247840
.L_pool_0602A984:
    .4byte 0x00240000
.L_pool_0602A988:
    .4byte 0x00242E44
.L_pool_0602A98C:
    .4byte 0x00242E40
.L_pool_0602A990:
    .4byte 0x00240000
.L_pool_0602A994:
    .4byte 0x00244204
.L_pool_0602A998:
    .4byte 0x00244200
.L_pool_0602A99C:
    .4byte 0x00240000
.L_pool_0602A9A0:
    .4byte 0x002439C4
.L_pool_0602A9A4:
    .4byte 0x002439C0
.L_pool_0602A9A8:
    .4byte 0x00240000
.L_pool_0602A9AC:
    .4byte 0x00245A44
.L_pool_0602A9B0:
    .4byte 0x00245A40
.L_pool_0602A9B4:
    .4byte 0x00240000
.L_pool_0602A9B8:
    .4byte 0x0024DA44
.L_pool_0602A9BC:
    .4byte 0x0024DA40
.L_pool_0602A9C0:
    .4byte 0x00240000
.L_pool_0602A9C4:
    .4byte 0x00248984
.L_pool_0602A9C8:
    .4byte 0x00248980
.L_pool_0602A9CC:
    .4byte 0x00240000
.L_pool_0602A9D0:
    .4byte 0x00248A44
.L_pool_0602A9D4:
    .4byte 0x00248A40
.L_pool_0602A9D8:
    .4byte 0x00240000
.L_pool_0602A9DC:
    .4byte 0x00251A04
.L_pool_0602A9E0:
    .4byte 0x00251A00
.L_pool_0602A9E4:
    .4byte 0x00240000
.L_pool_0602A9E8:
    .4byte 0x00245C84
.L_pool_0602A9EC:
    .4byte 0x00245C80
.L_0602A9F0:
    mov.l .L_pool_0602AAC0, r4
    mov.l .L_pool_0602AAC4, r13
    mov.l .L_pool_0602AAC8, r3
    mov.w .L_wpool_0602AAB8, r14
    mov.w .L_wpool_0602AABA, r12
    bra .L_0602AA3C
    mov.l @r3, r6
.L_0602A9FE:
    mov.l .L_pool_0602AACC, r4
    mov.l .L_pool_0602AAD0, r13
    mov.l .L_pool_0602AAD4, r3
    bra .L_0602AA0E
    nop
.L_0602AA08:
    mov.l .L_pool_0602AAD8, r4
    mov.l .L_pool_0602AADC, r13
    mov.l .L_pool_0602AAE0, r3
.L_0602AA0E:
    mov r5, r14
    mov.l @r3, r6
    bra .L_0602AA3C
    mov r7, r12
.L_0602AA16:
    mov.l .L_pool_0602AAE4, r4
    mov.l .L_pool_0602AAE8, r13
    mov.l .L_pool_0602AAEC, r3
    mov.l @r3, r6
    bra .L_0602AA2C
    mov r5, r14
.L_0602AA22:
    mov.l .L_pool_0602AAF0, r4
    mov.l .L_pool_0602AAF4, r13
    mov.l .L_pool_0602AAF8, r3
    mov.w .L_wpool_0602AAB8, r14
    mov.l @r3, r6
.L_0602AA2C:
    bra .L_0602AA3C
    mov r8, r12
.L_0602AA30:
    mov.l .L_pool_0602AAFC, r4
    mov r5, r14
    mov.l .L_pool_0602AB00, r13
    mov r9, r12
    mov.l .L_pool_0602AB04, r3
    mov.l @r3, r6
.L_0602AA3C:
    mov.w .L_wpool_0602AABC, r8
    sub r14, r8
    shlr2 r8
    shlr2 r8
    mov r8, r3
    tst r11, r3
    bt .L_0602AA4C
    add #0x1, r8
.L_0602AA4C:
    mov.l .L_pool_0602AB08, r5
    mov.l .L_copy_bytes_0602AB0C, r3
    jsr @r3
    nop
    mov.w .L_wpool_0602AABE, r9
    mov.l .L_pool_0602AB08, r5
    mov.l .L_pool_0602AB10, r4
    mov.l .L_fill_map_char_0602AB14, r2
    jsr @r2
    mov r9, r6
    mov.l .L_pool_0602AB08, r5
    mov.l .L_pool_0602AB18, r4
    mov.l .L_fill_map_char_0602AB14, r3
    jsr @r3
    mov r9, r6
    mov.b @r10, r0
    tst r0, r0
    bt .L_0602AA86
    mov.l .L_answer_yes_0602AB1C, r3
    mov.b r11, @r3
    mov.l .L_pool_0602AB20, r2
    mov.l .L_pool_0602AB24, r5
    mov.l .L_pool_0602AB28, r4
    mov.l .L_copy_bytes_0602AB0C, r1
    jsr @r1
    mov.l @r2, r6
    mov.l .L_answer_yes_0602AB1C, r3
    bsr draw_choices
    mov.b @r3, r4
.L_0602AA86:
    shlr2 r12
    mov.l .L_pool_0602AB10, r5
    shlr2 r14
    mov.l .L_put_box_256_0602AB2C, r2
    mov #0xA, r7
    mov.l r9, @-r15
    mov r8, r6
    mov.l .L_pool_0602AB08, r3
    shlr r12
    mov.l r3, @-r15
    shlr r14
    mov.l r12, @-r15
    mov.l r14, @-r15
    jsr @r2
    mov r13, r4
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602AAB8:
    .2byte 0x0248
.L_wpool_0602AABA:
    .2byte 0x00C0
.L_wpool_0602AABC:
    .2byte 0x02C0
.L_wpool_0602AABE:
    .2byte 0x0200
    .balign 4
.L_pool_0602AAC0:
    .4byte 0x00240000
.L_pool_0602AAC4:
    .4byte 0x0024D9C4
.L_pool_0602AAC8:
    .4byte 0x0024D9C0
.L_pool_0602AACC:
    .4byte 0x00240000
.L_pool_0602AAD0:
    .4byte 0x00244344
.L_pool_0602AAD4:
    .4byte 0x00244340
.L_pool_0602AAD8:
    .4byte 0x00240000
.L_pool_0602AADC:
    .4byte 0x00245484
.L_pool_0602AAE0:
    .4byte 0x00245480
.L_pool_0602AAE4:
    .4byte 0x00240000
.L_pool_0602AAE8:
    .4byte 0x00246044
.L_pool_0602AAEC:
    .4byte 0x00246040
.L_pool_0602AAF0:
    .4byte 0x00240000
.L_pool_0602AAF4:
    .4byte 0x00248304
.L_pool_0602AAF8:
    .4byte 0x00248300
.L_pool_0602AAFC:
    .4byte 0x00240000
.L_pool_0602AB00:
    .4byte 0x0024A2C4
.L_pool_0602AB04:
    .4byte 0x0024A2C0
.L_pool_0602AB08:
    .4byte 0x25E20000
.L_copy_bytes_0602AB0C:
    .4byte copy_bytes
.L_pool_0602AB10:
    .4byte 0x25E64000
.L_fill_map_char_0602AB14:
    .4byte fill_map_char
.L_pool_0602AB18:
    .4byte 0x25E66000
.L_answer_yes_0602AB1C:
    .4byte answer_yes
.L_pool_0602AB20:
    .4byte 0x00220C80
.L_pool_0602AB24:
    .4byte 0x25E30000
.L_pool_0602AB28:
    .4byte 0x00220000
.L_put_box_256_0602AB2C:
    .4byte put_box_256
