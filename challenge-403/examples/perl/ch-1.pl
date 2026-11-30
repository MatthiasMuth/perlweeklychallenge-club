#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 403 Task 1: Odd Letters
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

sub odd_letters( $int ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", 5, 4 ],
    [ "Example 2", 33, 0 ],
    [ "Example 3", 12, 4 ],
    [ "Example 4", 204, 7 ],
    [ "Example 5", 123, 5 ],
);

is odd_letters( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
