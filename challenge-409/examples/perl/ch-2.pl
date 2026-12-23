#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 409 Task 2: Sort Columns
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

sub sort_columns( @arrays ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", ["q"], 0 ],
    [ "Example 2", ["aaa", "aaa", "aaa"], 0 ],
    [ "Example 3", ["abb", "acc", "adc"], 1 ],
    [ "Example 4", ["bag", "bad", "ace"], 2 ],
    [ "Example 5", ["m", "n", "k"], 0 ],
);

is sort_columns( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
