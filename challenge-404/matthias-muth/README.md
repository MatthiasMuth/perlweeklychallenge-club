# Challenge 404 tasks: Vowel Extractor - Total Distance
**Challenge 404 solutions in Perl by Matthias Muth**

## Task 1: Vowel Extractor

> You are given a string of lowercase English letters.<br/>
> Write a script to filter out every vowel (a, e, i, o, u) while preserving the relative order of all remaining characters and return the resulting string, or an empty string if no non-vowel characters remain.
>
> **Example 1**
>
> ```text
> Input: $str = "algorithm"
> Output: "lgrthm"
>
> The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in order.
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "uoiea"
> Output: ""
>
> Every character in the input is one of the five vowels, so all characters are dropped.
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "rhythms"
> Output: "rythms"
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "baaabaa"
> Output: "bb"
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "z"
> Output: "z"
> ```


Lorem ipsum dolor sit amet...

```perl
sub vowel_extractor() {
    ...;
}
```

## Task 2: Total Distance

> You are given a string of lowercase English letters.<br/>
> Write a script to compute the total distance a single pointer travels from index 0 to type each character sequentially. At each step, the move cost is the absolute difference between the current position and the next character’s position, assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.
>
> **Example 1**
>
> ```text
> Input: $str = "top"
> Output: 9
>
> 't' (index 4) = | 0 - 4 | = 4
> 'o' (index 8) = | 4 - 8 | = 4
> 'p' (index 9) = | 9 - 8 | = 1
> Total distance = 4 + 5 + 1 = 9
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "reed"
> Output: 14
>
> 'r' (index 3)  = | 0 - 3  | = 3
> 'e' (index 2)  = | 3 - 2  | = 1
> 'e' (index 2)  = | 2 - 2  | = 0
> 'd' (index 12) = | 2 - 12 | = 10
> Total distance = 3 + 1 + 0 + 10 = 14
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "zap"
> Output: 29
>
> 'z' (index 19) = | 0 - 19| = 19
> 'a' (index 10) = |19 - 10| = 9
> 'p' (index 9)  = |10 - 9 | = 1
> Total distance = 19 + 9 + 1 = 29
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "qqq"
> Output: 0
>
> 'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| = 0 for each step.
> Total distance = 0 + 0 + 0 = 0
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "wer"
> Output: 3
>
> 'w' (index 1) = |0 - 1| = 1
> 'e' (index 2) = |1 - 2| = 1
> 'r' (index 3) = |2 - 3| = 1
> Total distance = 1 + 1 + 1 = 3
> ```


Lorem ipsum dolor sit amet...

```perl
sub total_distance() {
    ...;
}
```

#### **Thank you for the challenge!**
