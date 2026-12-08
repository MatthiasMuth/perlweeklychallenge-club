#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 403 Task 1: Odd Letters
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub odd_letters( $int ) {
    my @results;
    return @results;
}

use lib qw( . ../../../lib );
use MultiTest;

my @tests = (
    [ "Example 1", 5, 4 ],
    [ "Example 2", 33, 0 ],
    [ "Example 3", 12, 4 ],
    [ "Example 4", 204, 7 ],
    [ "Example 5", 123, 5 ],
);

run( "odd_letters", \@tests );

__END__
is odd_letters( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
