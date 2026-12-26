/* bucket_scan: ours, not in CCE
 * A macro: links the depth buckets in use into the VDP1 list, farthest first, and empties them. Nearly all buckets are
 * empty, so it goes by the notes: a byte for each depth, 1 once a command was the first in a bucket there (bucket_add,
 * vx_link in src/vdp1x.c). Both CPUs leave the same ones. Only the depths with a note are read.
 *
 * A depth has two buckets of a long, a word for the first command's slot and one for the last's: the master's, then the
 * slave's, which is linked first. \slave, \master: the registers with the last command so far of the list each goes
 * to, one register for both in a one-player race. In: r8 = the end of the notes to go through, r10 = their start.
 * Uses r0 to r3, r5 and r8 to r13.
 *
 * It looks for the start only at a note, so past it it may read on, to the long before BUCKET_NOTES at most, which is
 * never 0. It reads through the cache: both CPUs purge theirs right before, and what draws writes the buckets past it. */
    .macro bucket_scan slave, master
    mov.l .Lpool_links\@, r9
    mov.l .Lpool_from_notes\@, r11
    mov #0, r2
    add #-4, r8
.Lnotes_from\@:
    mov.l @r8, r0
.Lnotes\@:
    add #-4, r8
    tst r0, r0
    bt/s .Lnotes\@
    mov.l @r8, r0
    /* the long before that, going down, has a note */
    add #4, r8
    cmp/hs r10, r8
    bf .Lend\@
    mov.l @r8, r0
    mov r8, r5  /* the end of the buckets of these four depths */
    shll2 r5
    shll r5
    add r11, r5
    mov.l r2, @r8
.Ldepth\@:
    tst #1, r0
    bf/s .Lused\@
    add #-8, r5
.Ldepth_next\@:
    shlr8 r0
    tst r0, r0
    bf .Ldepth\@
    bra .Lnotes_from\@
    add #-4, r8
.Lused\@:
    mov.l @(4, r5), r1
    mov.l @r5, r3
    tst r1, r1
    bt .Lmaster\@
    shll2 \slave
    shll \slave
    add r9, \slave
    swap.w r1, r13
    mov.w r13, @\slave  /* the last command so far links on to the bucket's first */
    mov.l r2, @(4, r5)  /* the bucket emptied */
    extu.w r1, \slave
.Lmaster\@:
    tst r3, r3
    bt .Ldepth_next\@
    shll2 \master
    shll \master
    add r9, \master
    swap.w r3, r13
    mov.w r13, @\master
    mov.l r2, @r5
    bra .Ldepth_next\@
    extu.w r3, \master
    .balign 4
.Lpool_links\@:
    .4byte COMMANDS_LINK
.Lpool_from_notes\@:
    .4byte (BUCKETS + 32 - (BUCKET_NOTES << 3)) & 0xFFFFFFFF
.Lend\@:
    .endm
