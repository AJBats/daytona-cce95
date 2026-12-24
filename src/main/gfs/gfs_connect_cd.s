/* gfs_connect_cd: CCE's 0600DC38-0600DCC1
 * Sets the CD block up for the library and turns its answer into an error number. */
    .global gfs_connect_cd
gfs_connect_cd:
    mov.l r14, @-r15
    mov #-0x2, r2
    mov.w .L_wpool_0600DD46, r0
    sts.l pr, @-r15
    mov.l .L_gfs_memory_0600DD50, r14
    add #-0x4, r15
    mov.l r4, @r15
    mov.l @r14, r3
    mov.l @(r0, r3), r1
    and r2, r1
    mov.l r1, @(r0, r3)
    mov.l @r15, r5
    mov.l @r14, r4
    mov.w .L_wpool_0600DD48, r3
    mov.l .L_cdr_init_0600DD54, r1
    jsr @r1
    add r3, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600DC6C
    mov.l @r14, r3
    mov #0x1, r2
    mov.w .L_wpool_0600DD46, r0
    mov.l @(r0, r3), r1
    or r2, r1
    mov.l r1, @(r0, r3)
.L_0600DC6C:
    mov r4, r0
    cmp/eq #-0x10, r0
    bt .L_0600DCAE
    cmp/eq #-0xF, r0
    bt .L_0600DCA4
    cmp/eq #-0xE, r0
    bt .L_0600DC9A
    cmp/eq #-0xD, r0
    bt .L_0600DC90
    cmp/eq #0x0, r0
    bt .L_0600DC86
    bra .L_0600DCB8
    nop
.L_0600DC86:
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600DC90:
    mov #-0x17, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600DC9A:
    mov #-0x2, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600DCA4:
    mov #-0x3, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600DCAE:
    mov #-0x19, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600DCB8:
    mov #-0x1, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
