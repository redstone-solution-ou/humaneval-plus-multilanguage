-module(solution).
-export([can_arrange/1]).

-doc """
Returns the largest index of an element of `Arr` that is not greater than
or equal to the element immediately preceding it. Indices are zero-based:
the first element of the list has index 0. If no such element exists,
returns -1. The given list does not contain duplicate values.

Examples:

```
1> solution:can_arrange([1, 2, 4, 3, 5]).
3
2> solution:can_arrange([1, 2, 3]).
-1
```
""".
-spec can_arrange(Arr :: [number()]) -> integer().
can_arrange(Arr) ->
    erlang:error(not_implemented).
