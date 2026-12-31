-module(solution).
-export([below_threshold/2]).

-doc """
Returns `true` if all numbers in the list `L` are below the threshold `T`,
and `false` otherwise.

```
1> solution:below_threshold([1, 2, 4, 10], 100).
true
2> solution:below_threshold([1, 20, 4, 10], 5).
false
```
""".
-spec below_threshold(L :: [number()], T :: integer()) -> boolean().
below_threshold(L, T) ->
    lists:all(fun(X) -> X < T end, L).
