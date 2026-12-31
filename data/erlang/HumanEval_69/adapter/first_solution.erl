-module(solution).

-export([search/1]).

-doc """
Takes a non-empty list of positive integers and returns the greatest integer
that is greater than zero and whose frequency is greater than or equal to the
value of the integer itself.

The frequency of an integer is the number of times it appears in the list.
If no such value exists, returns -1.

Examples:

```
1> solution:search([4, 1, 2, 2, 3, 1]).
2
2> solution:search([1, 2, 2, 3, 3, 3, 4, 4, 4]).
3
3> solution:search([5, 5, 4, 4, 4]).
-1
```
""".
-spec search(Numbers :: [pos_integer(), ...]) -> pos_integer() | -1.
search(Numbers) ->
    maps:fold(
        fun
            (N, Count, Best) when N > 0, Count >= N -> max(N, Best);
            (_N, _Count, Best) -> Best
        end,
        -1,
        frequencies(Numbers)
    ).

frequencies(Numbers) ->
    lists:foldl(
        fun(N, Counts) ->
            maps:update_with(N, fun(Count) -> Count + 1 end, 1, Counts)
        end,
        #{},
        Numbers
    ).
