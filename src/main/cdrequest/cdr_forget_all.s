/* cdr_forget_all: CCE's 06010040-060100B7
 * Drops everything asked for and frees all filters and parts. */
    .global cdr_forget_all
cdr_forget_all:
    mov.l .L_cdr_memory_060100F8, r5
    mov #0x0, r4
    mov #0x17, r7
    mov r4, r6
.L_06010048:
    mov.l @r5, r0
    mov.b r4, @(r0, r6)
    mov.l @r5, r0
    mov r0, r3
    add #0x18, r3
    add r6, r3
    add #0x1, r6
    cmp/ge r7, r6
    bf/s .L_06010048
    mov.b r4, @r3
    mov.l @r5, r3
    mov #-0x1, r6
    mov.l r4, @(48, r3)
    mov #0x4C, r0
    mov.l @r5, r2
    mov.l r6, @(52, r2)
    mov.l @r5, r3
    mov.l r6, @(56, r3)
    mov.l @r5, r2
    mov.l r4, @(60, r2)
    mov.l @r5, r3
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    mov #0x50, r0
    mov.l r4, @(r0, r3)
    mov #0x54, r0
    mov.l @r5, r3
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    mov #0x58, r0
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    mov.w .L_wpool_060100F0, r0
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    add #0x8, r0
    mov.l r4, @(r0, r3)
    add #0x1C, r0
    mov.l @r5, r3
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    add #0x10, r0
    mov.l r4, @(r0, r3)
    add #0x10, r0
    mov.l @r5, r3
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    add #0x18, r0
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    mov.w .L_wpool_060100EC, r0
    mov.l r4, @(r0, r3)
    mov.l @r5, r3
    add #0x4, r0
    rts
    mov.l r4, @(r0, r3)
