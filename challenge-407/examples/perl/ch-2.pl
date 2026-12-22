#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 407 Task 2: Unroll Excel Range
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

sub unroll_excel_range( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "A1:A1", 1 ],
    [ "Example 2", "Z9:AA11", 6 ],
    [ "Example 3", "K12:L9", 8 ],
    [ "Example 4", "C100:A100", 3 ],
    [ "Example 5", "B2:E4", 12 ],
);

is unroll_excel_range( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
