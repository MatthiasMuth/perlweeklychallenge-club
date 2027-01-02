# Challenge 406 tasks: Abbreviation Magic - Equal Score
**Challenge 406 solutions in Perl by Matthias Muth**

## Task 1: Abbreviation Magic

> You are given a string of lowercase English letters.<br/>
> Write a script to create abbreviation of the given string using the expression: first_char + str(length - 2) + last_char when the string size is > 2 otherwise keep it as is.
>
> **Example 1**
>
> ```text
> Input: $str = "dig"
> Output: "d1g"
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "internationalization"
> Output: "i18n"
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "weekly"
> Output: "w4y"
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "perl"
> Output: "p2l"
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "challenge"
> Output: "c7e"
> ```


This is a perfect example of how the power of Perl makes concise solutions possible. In fact, with a regular expression and Perl's substitution operator `s///`, the task can be solved in a single expression:

```perl
use v5.36;

sub abbreviation_magic( $str ) {
    return $str =~ s< ^(.) (.*?) (.)$ >{ $1 . length( $2 ) . $3 }xer;
}
```

The pattern captures the first letter, everything in between, and the last letter. Using the `/e` option, the captures are used to produce the replacement string using a Perl expression rather than just a literal string. The first and the last letters are preserved as-is, but the center capture is replaced by its length. The `/r` option causes the resulting string to be returned instead of the number of substitutions made, so we can directly return the result. That's all.

## Task 2: Equal Score

> You are given a string of lowercase English letters.<br/>
> The score of a string is the sum of the positions of its characters in the alphabet, where 'a' = 1, 'b' = 2, …, 'z' = 26.<br/>
> Write a script to find out if there exists an index i such that the given string can be split into two non-empty substrings str[0..i] and str[(i + 1)..(n - 1)] that have equal scores. The score of a string is the sum of the positions of its characters in the alphabets: a=1, b=2 etc.
>
> **Example 1**
>
> ```text
> Input: $str = "aa"
> Output: true
>
> Split at i = 0: Left "a" = 2, Right "a" = 2
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "az"
> Output: false
>
> Split at i = 0: Left "a" = 1, Right "z" = 26
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "fcba"
> Output: true
>
> Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length 3)
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "aaaa"
> Output: true
>
> Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "abed"
> Output: false
>
> i = 0: Left "a" = 1, Right "bed" = 11
> i = 1: Left "ab" = 3, Right "ed" = 9
> i = 2: Left "abe" = 8, Right "d" = 4
> ```

For this task's solution, I first create the running sums of the characters' alphabet position values, using `reductions` from `List::Util`.

`map { ord( $_ ) - ord( "a" ) + 1 } split "", $str` produces the list of positions.

Then, feeding that list into `reductions { $a + $b }` returns the values summed up to each position. 

This serves two purposes:

* The last value in the result list of `reductions` is the sum of all values, and thus the *score* of the string.
* At the same time, each value in the resulting list represents the score of the substring up to that point.<br/>
  If the string can be split into two parts of equal score, their score will be exactly half the  score of the complete string.<br/>For finding out whether such an exact split is possible, we therefore only need to check whether a value of half the complete score exists in the reductions array.

This means that the task can be solved with two statements, with `scalar grep` returning a non-zero number if the half score was found:  

```perl
use v5.36;
use List::Util qw( reductions );

sub equal_score( $str ) {
    my @sums = reductions { $a + $b }
        map { ord( $_ ) - ord( "a" ) + 1 } split "", $str;
    return ( scalar grep { $_ == $sums[-1] / 2 } @sums ) != 0;
}
```

#### **Thank you for the challenge!**
