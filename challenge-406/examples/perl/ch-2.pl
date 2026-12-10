#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 406 Task 2: Equal Score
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

sub equal_score( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "aa", T ],
    [ "Example 2", "az", F ],
    [ "Example 3", "fcba", T ],
    [ "Example 4", "aaaa", T ],
    [ "Example 5", "abed", F ],
);

is equal_score( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
