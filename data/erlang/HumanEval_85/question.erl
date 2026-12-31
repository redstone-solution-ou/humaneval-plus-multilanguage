-module(solution).
-export([add/1]).

-doc """
Given a non-empty list of integers `Lst`, returns the sum of the even
elements that are at odd indices. Indices start at 0.

Examples:

```
1> solution:add([4, 2, 6, 7]).
2
```
""".
-spec add(Lst :: [integer()]) -> integer().
add(_Lst) ->
    erlang:error(not_implemented).
