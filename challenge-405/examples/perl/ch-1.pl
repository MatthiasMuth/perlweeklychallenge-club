#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 405 Task 1: Single Character Delta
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

sub single_character_delta( $source, $target ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", ["ab", "acb"], T ],
    [ "Example 2", ["1203", "1213"], T ],
    [ "Example 3", ["a", ""], T ],
    [ "Example 4", ["cab", "ad"], F ],
    [ "Example 5", ["abc", "abc"], F ],
);

is single_character_delta( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
