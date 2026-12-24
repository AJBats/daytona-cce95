/* load_save_only: CCE's 06028A3E-06028AF7
 * Loads the records from the cartridge or, without one, the console, with no question asked; the
 * defaults if they can't be read. For the modem. */
    .global load_save_only
load_save_only:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_find_save_devices_call_06028AD4, r3
    jsr @r3
    nop
    mov.l .L_set_defaults_06028AD8, r14
    mov.l .L_has_cartridge_06028ADC, r2
    jsr @r2
    nop
    exts.b r0, r0
    tst r0, r0
    bt .L_06028A74
    mov.l .L_read_cartridge_save_06028AE0, r3
    jsr @r3
    nop
    tst r0, r0
    bf .L_06028A7E
    mov.l .L_save_sum_right_06028AE4, r2
    jsr @r2
    nop
    exts.b r0, r0
    tst r0, r0
    bf .L_06028A92
    jsr @r14
    nop
    bra .L_06028AA0
    nop
.L_06028A74:
    mov.l .L_read_system_save_06028AE8, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_06028A86
.L_06028A7E:
    jsr @r14
    nop
    bra .L_06028AA0
    nop
.L_06028A86:
    mov.l .L_save_sum_right_06028AE4, r2
    jsr @r2
    nop
    exts.b r0, r0
    tst r0, r0
    bt .L_06028A9C
.L_06028A92:
    mov.l .L_unpack_save_06028AEC, r3
    jsr @r3
    nop
    bra .L_06028AA0
    nop
.L_06028A9C:
    jsr @r14
    nop
.L_06028AA0:
    mov.l .L_pool_06028AF0, r5
    mov #0x1, r4
.L_06028AA4:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_06028AA4
    mov #0x1A, r2
    mov.l .L_pool_06028AF4, r3
    mov.b r4, @r5
    mov.b r2, @r3
.L_06028AB6:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06028AB6
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_06028AC4:
    .2byte 0x0384
    .2byte 0xFFFF
    .balign 4
.L_pool_06028AC8:
    .4byte main_pads
.L_start_fade_out_06028ACC:
    .4byte start_fade_out
.L_pool_06028AD0:
    .4byte main_xband_leave
.L_find_save_devices_call_06028AD4:
    .4byte find_save_devices_call
.L_set_defaults_06028AD8:
    .4byte set_defaults
.L_has_cartridge_06028ADC:
    .4byte has_cartridge
.L_read_cartridge_save_06028AE0:
    .4byte read_cartridge_save
.L_save_sum_right_06028AE4:
    .4byte save_sum_right
.L_read_system_save_06028AE8:
    .4byte read_system_save
.L_unpack_save_06028AEC:
    .4byte unpack_save
.L_pool_06028AF0:
    .4byte 0x20100063
.L_pool_06028AF4:
    .4byte 0x2010001F
