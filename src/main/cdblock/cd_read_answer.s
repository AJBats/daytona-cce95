/* cd_read_answer: CCE's 0600A1F6-0600A22B
 * Reads the CD block's four answer registers to r4. */
    .global cd_read_answer
cd_read_answer:
    mov.l .L_pool_0600A220, r1
    mov.l .L_pool_0600A224, r2
    mov.w @r1, r3
    mov.w r3, @r4
    mov.w @r2, r0
    mov.l .L_pool_0600A228, r3
    mov.w r0, @(2, r4)
    mov.w @r3, r0
    mov.w r0, @(4, r4)
    mov.w @(12, r1), r0
    rts
    mov.w r0, @(6, r4)
.L_wpool_0600A20E:
    .2byte 0x00FF
.L_wpool_0600A210:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_pool_0600A214:
    .4byte 0x0000FFFE
.L_pool_0600A218:
    .4byte 0x25890008
.L_pool_0600A21C:
    .4byte 0x00240000
.L_pool_0600A220:
    .4byte 0x25890018
.L_pool_0600A224:
    .4byte 0x2589001C
.L_pool_0600A228:
    .4byte 0x25890020
