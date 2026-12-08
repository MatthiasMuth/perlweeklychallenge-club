#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 403 Task 2: Balanced Number
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub balanced_number( $num ) {
    my @results;
    return @results;
}

use lib qw( . ../../../lib );
use MultiTest;

my @tests = (
    [ "Example 1", "11", T ],
    [ "Example 2", "4202", T ],
    [ "Example 3", "25", F ],
    [ "Example 4", "937186", F ],
    [ "Example 5", "998877", T ],
);

run( "balanced_number", \@tests );

__END__
is balanced_number( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
