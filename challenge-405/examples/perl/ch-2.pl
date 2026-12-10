#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 405 Task 2: Substring Counter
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

sub substring_counter( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "zzzz", 10 ],
    [ "Example 2", "abcd", 4 ],
    [ "Example 3", "xxyyxx", 9 ],
    [ "Example 4", "bbbabbb", 13 ],
    [ "Example 5", "m", 1 ],
);

is substring_counter( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
