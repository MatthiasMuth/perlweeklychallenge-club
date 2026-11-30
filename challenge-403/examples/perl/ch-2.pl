#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 403 Task 2: Balanced Number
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

sub balanced_number( $num ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "11", T ],
    [ "Example 2", "4202", T ],
    [ "Example 3", "25", F ],
    [ "Example 4", "937186", F ],
    [ "Example 5", "998877", T ],
);

is balanced_number( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
