-module(solution).
-export([rounded_avg/2]).

-doc """
Computes the average of the integers from `N` through `M` (including both `N`
and `M`), where `N` and `M` are positive integers.

The average is rounded to the nearest integer, and a tie (a fractional part of
exactly one half) is rounded to the even neighbour. The result is returned as a
binary string with the prefix `"0b"`.

If `N` is greater than `M`, returns `-1`.

## Examples

```erlang
1> solution:rounded_avg(1, 5).
"0b11"
2> solution:rounded_avg(7, 5).
-1
3> solution:rounded_avg(10, 20).
"0b1111"
4> solution:rounded_avg(20, 33).
"0b11010"
```
""".
-spec rounded_avg(N :: pos_integer(), M :: pos_integer()) -> string() | -1.
rounded_avg(N, M) ->
    erlang:error(not_implemented).
