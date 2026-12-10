#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 406 Task 1: Abbreviation Magic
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

sub abbreviation_magic( $str ) {
    my @results;
    return @results;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "dig", "d1g" ],
    [ "Example 2", "internationalization", "i18n" ],
    [ "Example 3", "weekly", "w4y" ],
    [ "Example 4", "perl", "p2l" ],
    [ "Example 5", "challenge", "c7e" ],
);

is abbreviation_magic( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
