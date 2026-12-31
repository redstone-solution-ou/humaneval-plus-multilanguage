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
    last_drop(Arr, 1, -1).

%% Index is the zero-based index of the second element of the remaining list.
last_drop([Prev, Next | Rest], Index, _Last) when Next < Prev ->
    last_drop([Next | Rest], Index + 1, Index);
last_drop([_ | Rest], Index, Last) ->
    last_drop(Rest, Index + 1, Last);
last_drop([], _Index, Last) ->
    Last.
