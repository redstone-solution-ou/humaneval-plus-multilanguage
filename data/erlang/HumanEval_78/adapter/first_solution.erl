-module(solution).
-export([hex_key/1]).

-doc """
Counts the hexadecimal digits of `Num` that are primes.

`Num` is a hexadecimal number given as a string. A prime number, or a prime,
is a natural number greater than 1 that is not a product of two smaller
natural numbers.

Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...

So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).

Note: you may assume that the input is always a correct hexadecimal number or
the empty string, and that the symbols A, B, C, D, E, F are always uppercase.

## Examples

```erlang
1> solution:hex_key("AB").
1
2> solution:hex_key("1077E").
2
3> solution:hex_key("ABED1A33").
4
4> solution:hex_key("123456789ABCDEF0").
6
5> solution:hex_key("2020").
2
```
""".
-spec hex_key(Num :: string()) -> non_neg_integer().
hex_key(Num) ->
    length([Digit || Digit <- Num, is_prime_digit(Digit)]).

-spec is_prime_digit(char()) -> boolean().
is_prime_digit(Digit) ->
    lists:member(Digit, "2357BD").
