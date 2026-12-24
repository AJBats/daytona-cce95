/* start_fade_out: CCE's 06006270-060062AB
 * Starts a fade down to black. */
    .global start_fade_out
start_fade_out:
    mov.l .L_fade_state_06006294, r1
    mov #0x2, r3
    rts
    mov.b r3, @r1
.L_wpool_06006278:
    .2byte 0x4000
.L_wpool_0600627A:
    .2byte 0xFF01
    .balign 4
.L_pool_0600627C:
    .4byte 0x25E00000
.L_vdp2_registers_06006280:
    .4byte vdp2_registers
.L_pool_06006284:
    .4byte 0x0000FFFF
.L_pool_06006288:
    .4byte 0x25F80000
.L_pool_0600628C:
    .4byte 0x0000A080
.L_pool_06006290:
    .4byte 0x25E7FFFE
.L_fade_state_06006294:
    .4byte fade_state
.L_fade_level_06006298:
    .4byte fade_level
.L_fade_speed_0600629C:
    .4byte fade_speed
.L_pool_060062A0:
    .4byte 0x25F80114
.L_pool_060062A4:
    .4byte 0x25F80116
.L_pool_060062A8:
    .4byte 0x25F80118
