#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 409 Task 1: Smallest Matching Index
#
#       Perl solution template.
#       Uses test data extracted from the challenge task examples
#       to test the solution during development.
#       (Template by Matthias Muth)
#

use v5.20;
use warnings;
use feature 'signatures';
no warnings 'experimental::signatures';

sub smallest_matching_index( @ints ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", [5, 2, 0, 1, 2], -1 ],
    [ "Example 2", [1 .. 4], -1 ],
    [ "Example 3", [0 .. 3], 0 ],
    [ "Example 4", [10, 3, 2, 3, 4], 2 ],
    [ "Example 5", [4, 1, 1, 2, 4], 4 ],
);

is smallest_matching_index( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
