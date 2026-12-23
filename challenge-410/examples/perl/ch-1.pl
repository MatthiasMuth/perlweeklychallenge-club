#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 410 Task 1: Grid Column Width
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

sub grid_column_width( $matrix ) {
    my @results;
    return \@results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", [[0]], [1] ],
    [ "Example 2", [[-9, 100], [99, -1]], [2, 3] ],
    [ "Example 3", [[-1000000000, 1000000000]], [11, 10] ],
    [ "Example 4", [[4, 8, 15, 16]], [1, 1, 2, 2] ],
    [ "Example 5", [[-5], [-44], [333], [-2222]], [5] ],
);

is [ grid_column_width( $_->[1]->@* ) ], $_->[2], $_->[0]
    for @tests;

done_testing;
