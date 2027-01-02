#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 406 Task 2: Equal Score
#
#       Perl solution by Matthias Muth.
#

use v5.36;

use List::Util qw( reductions );

sub equal_score( $str ) {
    my @sums = reductions { $a + $b }
        map { ord( $_ ) - ord( "a" ) + 1 } split "", $str;
    return ( scalar grep { $_ == $sums[-1] / 2 } @sums ) != 0;
}

use lib qw( . ../../../lib );
use MultiTest;

my @tests = (
    [ "Example 1:", "aa", T ],
    [ "Example 2:", "az", F ],
    [ "Example 3:", "fcba", T ],
    [ "Example 4:", "aaaa", T ],
    [ "Example 5:", "abed", F ],
);

run( "equal_score", \@tests );

__END__
is equal_score( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
