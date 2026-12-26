/* link_buckets_slave: CCE's 06047866-060478B7
 * The slave CPU's half of the depth buckets. */

/* After both CPUs have drawn, each links a part of the depths into VDP1's command list, the slave the far part. */

    .global link_buckets_slave
link_buckets_slave:
    sts.l pr, @-r15
    mov.l .L_pool_06047894, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0604789C, r1
    mov.l @(4, r1), r4
    mov.l .L_pool_notes_end, r8
    mov.l .L_pool_notes_split, r10
    bsr link_buckets
    nop
    mov.l .L_pool_0604789C, r1
    mov.l r4, @(4, r1)
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06047884:
    .2byte 0x8000
.L_wpool_06047886:
    .2byte 0x01A8
.L_wpool_06047888:
    .2byte 0x01BC
.L_wpool_0604788A:
    .2byte 0x01AC
    .balign 4
.L_pool_0604788C:
    .4byte VDP1_LIST_ENDS
.L_pool_06047890:
    .4byte main_wait_slave
.L_pool_06047894:
    .4byte SH2_CCR
.L_pool_06047898:
    .4byte VDP1_IS_SPLIT
.L_pool_0604789C:
    .4byte SLAVE_LIST_END_THROUGH
.L_link_buckets_slave_060478A0:
    .4byte link_buckets_slave
.L_pool_060478A4:
    .4byte main_run_on_slave
.L_pool_notes:
    .4byte BUCKET_NOTES
.L_pool_notes_split:
    .4byte BUCKET_NOTES + 768  /* the master links the depths before it, the slave those from it on: about as much work */
.L_pool_master_first:
    .4byte COMMANDS_LINK + 0x1BC * 8  /* the link of the command its half begins with */
.L_pool_060478B0:
    .4byte COMMANDS
.L_pool_notes_end:
    .4byte BUCKET_NOTES + BUCKET_NOTES_SIZE
