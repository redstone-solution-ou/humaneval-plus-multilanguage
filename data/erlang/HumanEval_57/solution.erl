-module(solution).

-export([monotonic/1]).

-doc """
Returns `true` if the elements of the list `L` are monotonically increasing
or decreasing, and `false` otherwise.

## Examples

```erlang
1> solution:monotonic([1, 2, 4, 20]).
true
2> solution:monotonic([1, 20, 4, 10]).
false
3> solution:monotonic([4, 1, 0, -10]).
true
```
""".
-spec monotonic(L :: [integer()]) -> boolean().
monotonic(L) ->
    Sorted = lists:sort(L),
    L =:= Sorted orelse L =:= lists:reverse(Sorted).
