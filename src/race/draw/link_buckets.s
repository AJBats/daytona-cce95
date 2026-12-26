/* link_buckets: CCE's 06047748-0604776F, ours now
 * Links depth buckets into the command list in a one-player race: r4 = the last command so far, and then the new last
 * one; r8 = the end of the notes to go by, r10 = their start (bucket_scan.s). */
    .global link_buckets
link_buckets:
    bucket_scan r4, r4
    rts
    nop
    .balign 4
