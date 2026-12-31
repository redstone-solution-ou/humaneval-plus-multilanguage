-module(solution).
-export([sort_even/1]).

-doc """
Takes a list `L` and returns a list of the same length that is identical
to `L` at the odd indices, while its values at the even indices are the
values at the even indices of `L`, but sorted in ascending order.
Indices are counted from 0, so the first element is at an even index.

Examples:

```
1> solution:sort_even([1, 2, 3]).
[1,2,3]
2> solution:sort_even([5, 6, 3, 4]).
[3,6,5,4]
```
""".
-spec sort_even(L :: [number()]) -> [number()].
sort_even(L) ->
    {Evens, Odds} = split(L),
    interleave(lists:sort(Evens), Odds).

%% Splits a list into the elements at even and at odd indices.
split([]) ->
    {[], []};
split([H | T]) ->
    {Evens, Odds} = split(T),
    {[H | Odds], Evens}.

%% Takes elements alternately from the two lists, starting with the first.
interleave([], _) ->
    [];
interleave([H | T], Others) ->
    [H | interleave(Others, T)].
