#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 408 Task 2: Fancy String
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

sub fancy_string( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "weeekly", "weekly" ],
    [ "Example 2", "aabb", "aabb" ],
    [ "Example 3", "aaa", "aa" ],
    [ "Example 4", "bbbbbbb", "bb" ],
    [ "Example 5", "chaaallenge", "chaallenge" ],
);

is fancy_string( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
