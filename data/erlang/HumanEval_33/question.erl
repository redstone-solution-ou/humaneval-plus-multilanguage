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
sort_third(_L) ->
    erlang:error(not_implemented).
