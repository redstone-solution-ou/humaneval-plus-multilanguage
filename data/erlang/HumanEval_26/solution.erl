-module(solution).
-export([remove_duplicates/1]).

-doc """
From a list of integers, remove all elements that occur more than once.
Keep the order of the remaining elements the same as in the input.

```
1> solution:remove_duplicates([1, 2, 3, 2, 4]).
[1,3,4]
```
""".
-spec remove_duplicates(Numbers :: [integer()]) -> [integer()].
remove_duplicates(Numbers) ->
    Counts = count(Numbers),
    [N || N <- Numbers, maps:get(N, Counts) =:= 1].

-spec count([integer()]) -> #{integer() => pos_integer()}.
count(Numbers) ->
    lists:foldl(
        fun(N, Acc) ->
            maps:update_with(N, fun(Count) -> Count + 1 end, 1, Acc)
        end,
        #{},
        Numbers
    ).
