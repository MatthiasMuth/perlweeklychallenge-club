#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 407 Task 1: Toggle Case Combinations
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

sub toggle_case_combinations( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "12345", ["12345"] ],
    [ "Example 2", "a", ["a", "A"] ],
    [ "Example 3", "a1b2", ["a1b2", "a1B2", "A1b2", "A1B2"] ],
    [ "Example 4", "3z4", ["3z4", "3Z4"] ],
    [ "Example 5",
        "AbC",
        ["abc", "abC", "aBc", "aBC", "Abc", "AbC", "ABc", "ABC"] ],
);

is [ toggle_case_combinations( $_->[1] ) ], $_->[2], $_->[0]
    for @tests;

done_testing;
