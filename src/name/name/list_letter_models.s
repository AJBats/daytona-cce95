/* list_letter_models: CCE's 060296E4-06029775
 * Writes the addresses of the letters' 29 models to letter_models. */
    .global list_letter_models
list_letter_models:
    mov.l .L_letter_models_060297BC, r4
    mov.l .L_DAT_0602E90C_060297C0, r3
    mov.l .L_DAT_0602EA7C_060297C4, r2
    mov.l r3, @r4
    mov.l r2, @(4, r4)
    mov.l .L_DAT_0602EE74_060297C8, r3
    mov.l .L_DAT_0602F1D0_060297CC, r2
    mov.l r3, @(8, r4)
    mov.l r2, @(12, r4)
    mov.l .L_DAT_0602F4A4_060297D0, r3
    mov.l .L_DAT_0602FB90_060297D4, r2
    mov.l r3, @(16, r4)
    mov.l r2, @(20, r4)
    mov.l .L_DAT_0602FCF4_060297D8, r3
    mov.l .L_DAT_06030110_060297DC, r2
    mov.l r3, @(24, r4)
    mov.l r2, @(28, r4)
    mov.l .L_DAT_060302A0_060297E0, r3
    mov.l .L_DAT_06030340_060297E4, r2
    mov.l r3, @(32, r4)
    mov.l r2, @(36, r4)
    mov.l .L_DAT_06030518_060297E8, r3
    mov.l .L_DAT_060306A8_060297EC, r2
    mov.l r3, @(40, r4)
    mov.l r2, @(44, r4)
    mov.l .L_DAT_06030794_060297F0, r3
    mov.l .L_DAT_060309A8_060297F4, r2
    mov.l r3, @(48, r4)
    mov.l r2, @(52, r4)
    mov.l .L_DAT_06030B40_060297F8, r3
    mov.l r3, @(56, r4)
    mov #0x40, r0
    mov.l .L_DAT_0603122C_06029800, r3
    mov.l .L_DAT_06030EFC_060297FC, r2
    mov.l r2, @(60, r4)
    mov.l r3, @(r0, r4)
    mov.l .L_DAT_0603163C_06029804, r2
    mov #0x44, r0
    mov.l .L_DAT_06031F08_06029808, r3
    mov.l r2, @(r0, r4)
    mov.l .L_DAT_06032350_0602980C, r2
    mov #0x48, r0
    mov.l r3, @(r0, r4)
    mov #0x4C, r0
    mov.l .L_DAT_06032468_06029810, r3
    mov.l r2, @(r0, r4)
    mov.l .L_DAT_060326DC_06029814, r2
    mov #0x50, r0
    mov.l r3, @(r0, r4)
    mov #0x54, r0
    mov.l .L_DAT_060327E8_06029818, r3
    mov.l r2, @(r0, r4)
    mov.l .L_DAT_060329FC_0602981C, r2
    mov #0x58, r0
    mov.l r3, @(r0, r4)
    mov #0x5C, r0
    mov.l .L_DAT_06032B8C_06029820, r3
    mov.l r2, @(r0, r4)
    mov.l .L_DAT_06032CE4_06029824, r2
    mov #0x60, r0
    mov.l r3, @(r0, r4)
    mov #0x64, r0
    mov.l r2, @(r0, r4)
    mov #0x68, r0
    mov.l .L_DAT_0603118C_06029828, r3
    mov.l r3, @(r0, r4)
    mov.l .L_DAT_06031DFC_0602982C, r2
    mov #0x6C, r0
    mov.l .L_DAT_0602F658_06029830, r3
    mov.l r2, @(r0, r4)
    add #0x70, r4
    rts
    mov.l r3, @r4
