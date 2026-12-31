-module(solution).

-export([double_the_difference/1]).

-doc """
Returns the sum of the squares of the odd integers in `Numbers`.

Negative numbers and numbers that are not integers are ignored. Every float
is ignored, even one with an integral value such as `3.0`.

Returns `0` if `Numbers` is empty.

## Examples

```
1> solution:double_the_difference([1, 3, 2, 0]). % 1 + 9 + 0 + 0
10
2> solution:double_the_difference([-1, -2, 0]).
0
3> solution:double_the_difference([9, -2]).
81
4> solution:double_the_difference([0]).
0
```
""".
-spec double_the_difference(Numbers :: [number()]) -> non_neg_integer().
double_the_difference(Numbers) ->
    lists:sum([N * N || N <- Numbers, is_integer(N), N > 0, N rem 2 =:= 1]).
