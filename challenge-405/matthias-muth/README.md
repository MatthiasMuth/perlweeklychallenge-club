# Challenge 405 tasks: Single Character Delta - Substring Counter
**Challenge 405 solutions in Perl by Matthias Muth**

## Task 1: Single Character Delta

> You are given two strings, $source and $target.<br/>
> Write a script if you can transform $source into $target using exactly one of the following operations.<br/>
> Insert: add one character into $source to form $target<br/>
> Delete: Remove one character from $source to form $target<br/>
> Replace: Change one character in $source to a different character to form $target
>
> **Example 1**
>
> ```text
> Input: $source = "ab"
>        $target = "acb"
> Output: true
>
> Insert 'c' in 'ab'.
> ```
>
> **Example 2**
>
> ```text
> Input: $source = "1203"
>        $target = "1213"
> Output: true
>
> Replace '0' with '1' in '1203'.
> ```
>
> **Example 3**
>
> ```text
> Input: $source = "a"
>        $target = ""
> Output: true
>
> Delete 'a' from 'a'.
> ```
>
> **Example 4**
>
> ```text
> Input: $source = "cab"
>        $target = "ad
> Output: false
>
> Requires more than one edit.
> ```
>
> **Example 5**
>
> ```text
> Input: $source = "abc"
>        $target = "abc"
> Output: false
>
> Zero edits needed.
> ```


Lorem ipsum dolor sit amet...

```perl
sub single_character_delta() {
    ...;
}
```

## Task 2: Substring Counter

> You are given a string of lowercase English letters.<br/>
> Write a script to find the total count of contiguous non-empty substrings whose characters are all identical. Each positional occurrence of a uniform substring is counted separately by summing over every consecutive run of matching characters.
>
> **Example 1**
>
> ```text
> Input: $str = "zzzz"
> Output: 10
>
> Substrings ("z" × 4, "zz" × 3, "zzz" × 2, "zzzz" × 1) => 10.
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "abcd"
> Output: 4
>
> Substrings ("a", "b", "c", "d") have one distinct letter => 4.
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "xxyyxx"
> Output: 9
>
> Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
> Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "bbbabbb"
> Output: 13
>
> "bbb" (3 -> 6 substrings)
> "a" (1 -> 1 substring)
> "bbb" (3 -> 6 substrings)
> 6 + 1 + 6 = 13
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "m"
> Output: 1
> ```


Lorem ipsum dolor sit amet...

```perl
sub substring_counter() {
    ...;
}
```

#### **Thank you for the challenge!**
