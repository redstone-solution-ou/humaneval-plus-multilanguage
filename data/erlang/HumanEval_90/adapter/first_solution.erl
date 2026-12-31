-module(solution).
-export([next_smallest/1]).

-doc """
Returns the 2nd smallest element of a list of integers.

Equal elements count only once. Returns `undefined` if there is no such
element.

## Examples

```erlang
1> solution:next_smallest([1, 2, 3, 4, 5]).
2
2> solution:next_smallest([5, 1, 4, 3, 2]).
2
3> solution:next_smallest([]).
undefined
4> solution:next_smallest([1, 1]).
undefined
```
""".
-spec next_smallest(List :: [integer()]) -> integer() | undefined.
next_smallest(List) ->
    case lists:usort(List) of
        [_, Second | _] -> Second;
        _ -> undefined
    end.
