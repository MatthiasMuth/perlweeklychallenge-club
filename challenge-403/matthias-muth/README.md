# Challenge 403 tasks: Odd Letters - Balanced Number
**Challenge 403 solutions in Perl by Matthias Muth**

## Task 1: Odd Letters

> You are given a positive integer.<br/>
> Write a script to convert each digit in the given integer into its equivalent lowercase English word (‘zero’ to ’nine’) and return count of letters that appear odd number of times.
>
> **Example 1**
>
> ```text
> Input: $int = 5
> Output: 4
>
> Word: "five"
> Each letter (f,i,v,e) appears once, 4 odds.
> ```
>
> **Example 2**
>
> ```text
> Input: $int = 33
> Output: 0
>
> Word: "threethree"
> t,t,r: 2 times
> e: 4 times
>
> None odd times.
> ```
>
> **Example 3**
>
> ```text
> Input: $int = 12
> Output: 4
>
> Word: "onetwo"
> o: 2 times
> n,e,t,w: 1 time
>
> 4 odds.
> ```
>
> **Example 4**
>
> ```text
> Input: $int = 204
> Output: 7
>
> Word: "twozerofour"
>
> o: 3 times
> r: 2 times
> t,w,z,e,f,u: 1 time
> ```
>
> **Example 5**
>
> ```text
> Input: $int = 123
> Output: 5
>
> Word: "onetwothree"
>
> o,t: 2 times
> e: 3 times
> n,w,h,r: 1 time
> ```


Lorem ipsum dolor sit amet...

```perl
sub odd_letters() {
    ...;
}
```

## Task 2: Balanced Number

> You are given a string containing only digits.<br/>
> Write a script to find out if the given number is balanced. A string of digits is balanced if the sum of the digits at even indices is equal to the sum of digits at odd indices.
>
> **Example 1**
>
> ```text
> Input: $num = "11"
> Output: true
>
> Odd: 1
> Even: 1
> ```
>
> **Example 2**
>
> ```text
> Input: $num = "4202"
> Output: true
>
> Odd:  4,0 => 4 + 0 => 4
> Even: 2,2 => 2 + 2 => 4
> ```
>
> **Example 3**
>
> ```text
> Input: $num = "25"
> Output: false
> ```
>
> **Example 4**
>
> ```text
> Input: $num = "937186"
> Output: false
>
> Odd: 9,7,8 => 9 + 7 + 8 => 24
> Even: 3,1,6 => 3 + 1 + 6 => 10
> ```
>
> **Example 5**
>
> ```text
> Input: $num = "998877"
> Output: true
> ```


Lorem ipsum dolor sit amet...

```perl
sub balanced_number() {
    ...;
}
```

#### **Thank you for the challenge!**
