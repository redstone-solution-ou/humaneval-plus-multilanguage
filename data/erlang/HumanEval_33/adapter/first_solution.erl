-module(solution).
-export([sort_third/1]).

-doc """
Takes a list `L` and returns a list of the same length that is identical to
`L` at the indices that are not divisible by three, while its values at the
indices that are divisible by three are the values of `L` at those indices,
but sorted in ascending order. Indices start at 0.

Examples:

```erlang
1> solution:sort_third([1, 2, 3]).
[1,2,3]
2> solution:sort_third([5, 6, 3, 4, 8, 9, 2]).
[2,6,3,4,8,9,5]
```
""".
-spec sort_third([T]) -> [T] when T :: term().
sort_third(L) ->
    replace_thirds(L, lists:sort(thirds(L))).

%% The elements at the indices divisible by three.
thirds([X, _, _ | Rest]) -> [X | thirds(Rest)];
thirds([X | _]) -> [X];
thirds([]) -> [].

%% Puts the given values at the indices divisible by three.
replace_thirds([_, B, C | Rest], [X | Xs]) ->
    [X, B, C | replace_thirds(Rest, Xs)];
replace_thirds([_ | Rest], [X]) ->
    [X | Rest];
replace_thirds([], []) ->
    [].
