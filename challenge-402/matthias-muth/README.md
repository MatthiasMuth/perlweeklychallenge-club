# Challenge 402 tasks: Letters Only Hex - Circular String Rotations
**Challenge 402 solutions in Perl by Matthias Muth**

## Task 1: Letters Only Hex

> You are given a string representing a decimal integer >= 1 without leading zeros.<br/>
> Write a script that to convert the given string into its uppercase hexadecimal representation. Replace every digit ‘0’ with the letter ‘O’, also replace every digit ‘1’ with the letter ‘I’. The resulting string should only contain characters: ‘A’, ‘B’, ‘C’, ‘D’, ‘E’, ‘F’, ‘I’, and ‘O’.
>
> **Example 1**
>
> ```text
> Input: $expr = "16"
> Output: "IO"
> ```
>
> **Example 2**
>
> ```text
> Input: $expr = "10"
> Output: "A"
> ```
>
> **Example 3**
>
> ```text
> Input: $expr = "2748"
> Output: "ABC"
> ```
>
> **Example 4**
>
> ```text
> Input: $expr = "4098"
> Output: ""
>
> Hex equivalent: 1002 => IOO2
> Mostly valid characters (1, 0, 0), but fails because of a single '2'.
> ```


Lorem ipsum dolor sit amet...

```perl
sub letters_only_hex() {
    ...;
}
```

## Task 2: Circular String Rotations

> You are given a string containing lowercase English letters and directions array in the form [direction, amount]. The direction 0 is left shift and direction 1 is right shift.<br/>
> Write a script to apply the sequence of left and right rotations to the given string and return the final string.
>
> **Example 1**
>
> ```text
> Input: $str = "hello"
>        @directions = ([1, 3], [0, 3])
> Output: "hello"
>
> Operation 1: [1,3]
> Right 1: "ohell"
> Right 2: "lohel"
> Right 3: "llohe"
>
> Operation 2: [0, 3]
> Left 1: "lohel"
> Left 2: "ohell"
> Left 3: "hello"
> ```
>
> **Example 2**
>
> ```text
> Input: $str = "abcd"
>        @directions = ([1, 6])
> Output: "cdab"
> ```
>
> **Example 3**
>
> ```text
> Input: $str = "coding"
>        @directions = ([0, 4], [1, 2])
> Output: "dingco"
> ```
>
> **Example 4**
>
> ```text
> Input: $str = "planet"
>        @directions = ([0, 11], [1, 4], [0, 2])
> Output: "netpla"
> ```
>
> **Example 5**
>
> ```text
> Input: $str = "z"
>        @directions = ([0, 5], [1, 9])
> Output: "z"
> ```
>
> **Example 6**
>
> ```text
> Input: $str = "jubilee"
>        @directions = ([0, 12], [1, 3], [0, 9])
> Output: "leejubi"
> ```


Lorem ipsum dolor sit amet...

```perl
sub circular_string_rotations() {
    ...;
}
```

#### **Thank you for the challenge!**
