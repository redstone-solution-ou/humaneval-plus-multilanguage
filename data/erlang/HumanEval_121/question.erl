-module(solution).
-export([solution/1]).

-doc """
Returns the sum of all the odd elements of `Numbers` that are in even positions.

`Numbers` is a non-empty list of integers. Positions are counted from 0, so the
first element is in an even position.

## Examples

```erlang
1> solution:solution([5, 8, 7, 1]).
12
2> solution:solution([3, 3, 3, 3, 3]).
9
3> solution:solution([30, 13, 24, 321]).
0
```
""".
-spec solution(Numbers :: [integer(), ...]) -> integer().
solution(_Numbers) ->
    erlang:error(not_implemented).
