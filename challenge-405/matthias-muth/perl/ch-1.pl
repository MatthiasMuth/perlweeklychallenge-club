#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 405 Task 1: Single Character Delta
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub single_character_delta( $source, $target ) {

    # If the lengths of source and target string differ by 1,
    # there's exactly one character added or deleted.
    # An added character can be anywhere before, between or after
    # the existing characters. Example: /^.?a.?b.?c.?d.?$/.
    # A deleted character must be one of the existing characters
    # missing in the target string. Example: /^a?b?c?d?$/.
    if ( abs( length( $source ) - length( $target ) ) == 1 ) {
        my $re =
            length( $source ) < length( $target )
            ? ( ".?" . ( join ".?", split //, $source ) . ".?" )
            : join "", map "$_?", split //, $source;
        return $target =~ /^$re$/;
    }

    # No addition or deletion, so exactly one character must have changed.
    # Source and target string need to be of the same length.
    # After a string XOR of source and target, the count of non-zero
    # characters has to be exactly 1.
    return length( $source ) == length( $target )
        && ( my $xor = $source ^. $target ) =~ tr/\0//cd == 1;

}

use lib qw( . ../../../lib );
use MultiTest;

my @tests = (
    [ "Example 1:", ["ab", "acb"], T ],
    [ "Example 2:", ["1203", 1213], T ],
    [ "Example 3:", ["a", ""], T ],
    [ "Example 4:", ["cab", "ad"], F ],
    [ "Example 5:", ["abc", "abc"], F ],
    [ "Own Test 1:", ["abcdef", "axcdef"], T ],
    [ "Own Test 2:", ["abcdef", "axcdey"], F ],
    [ "Own Test 3:", ["", "a"], T ],
);

run( "single_character_delta", \@tests );

__END__
is single_character_delta( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
