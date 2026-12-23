#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 410 Task 2: Top Five Scores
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

sub top_five_scores( $scores ) {
    my @results;
    return \@results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", [[1, 0], [1, 0], [1, 0], [1, 0], [1, 0]], [[1, 0]] ],
    [ "Example 2",
        [
          [5, 80],
          [2, 90],
          [5, 80],
          [2, 90],
          [5, 80],
          [2, 90],
          [5, 80],
          [2, 90],
          [5, 80],
          [2, 90],
        ],
        [[2, 90], [5, 80]] ],
    [ "Example 3",
        [[3, 99], [3, 99], [3, 99], [3, 99], [3, 99], [3, 10]],
        [[3, 81]] ],
    [ "Example 4",
        [[10, 51], [10, 50], [10, 50], [10, 50], [10, 50], [10, 53]],
        [[10, 50]] ],
    [ "Example 5",
        [[1, 100], [1, 90], [1, 90], [1, 80], [1, 80], [1, 70], [1, 70]],
        [[1, 88]] ],
);

is [ top_five_scores( $_->[1]->@* ) ], $_->[2], $_->[0]
    for @tests;

done_testing;
