#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 408 Task 1: Balanced Letter Frequencies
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

sub balanced_letter_frequencies( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "x", T ],
    [ "Example 2", "abcdef", T ],
    [ "Example 3", "aabbccdd", T ],
    [ "Example 4", "aabbc", F ],
    [ "Example 5", "zzzyyyww", F ],
);

is balanced_letter_frequencies( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
