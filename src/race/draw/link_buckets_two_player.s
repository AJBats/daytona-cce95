/* link_buckets_two_player: CCE's 06047770-060477B3, ours now
 * Links the depth buckets' commands into two lists, one for each player's view, which each CPU draws one of: r6 = the
 * last command so far of the master's, r7 = of the slave's; r8 and r10 as in link_buckets. */
    .global link_buckets_two_player
link_buckets_two_player:
    bucket_scan r7, r6
    rts
    nop
    .balign 4
