#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 406 Task 1: Abbreviation Magic
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub abbreviation_magic( $str ) {
    return $str =~ s< ^(.) (.*?) (.)$ >{ $1 . length( $2 ) . $3 }xer;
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
