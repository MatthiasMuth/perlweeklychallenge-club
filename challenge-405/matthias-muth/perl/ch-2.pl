#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 405 Task 2: Substring Counter
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub substring_counter( $str ) {
    my $count = 0;
    while ( $str =~ /(.)\g-1*/g ) {
        my $n = length( $& );
        $count += $n * ( $n + 1 ) / 2;
    }
    return $count;
}

use lib qw( . ../../../lib );
use MultiTest;

my @tests = (
    [ "Example 1", "zzzz", 10 ],
    [ "Example 2", "abcd", 4 ],
    [ "Example 3", "xxyyxx", 9 ],
    [ "Example 4", "bbbabbb", 13 ],
    [ "Example 5", "m", 1 ],
);

run( "substring_counter", \@tests );

__END__
is substring_counter( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
