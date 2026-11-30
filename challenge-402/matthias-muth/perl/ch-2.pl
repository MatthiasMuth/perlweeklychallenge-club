#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 402 Task 2: Circular String Rotations
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub circular_string_rotations( $str, $directions ) {
    my @results;
    return @results;
}

use lib qw( . ../../../lib );
use MultiTest;

my @tests = (
    [ "Example 1", ["hello", [[1, 3], [0, 3]]], "hello" ],
    [ "Example 2", ["abcd", [[1, 6]]], "cdab" ],
    [ "Example 3", ["coding", [[0, 4], [1, 2]]], "dingco" ],
    [ "Example 4", ["xyz", [[0, 2], [0, 2], [1, 1]]], "xyz" ],
    [ "Example 5", ["z", [[0, 5], [1, 9]]], "z" ],
);

run( "circular_string_rotations", \@tests );

__END__
is circular_string_rotations( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
