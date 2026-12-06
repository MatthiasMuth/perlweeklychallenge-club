#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 404 Task 2: Total Distance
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

sub total_distance( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "top", 9 ],
    [ "Example 2", "reed", 14 ],
    [ "Example 3", "zap", 29 ],
    [ "Example 4", "qqq", 0 ],
    [ "Example 5", "wer", 3 ],
);

is total_distance( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
