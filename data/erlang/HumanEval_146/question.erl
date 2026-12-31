-module(solution).
-export([special_filter/1]).

-doc """
Returns the number of elements of `Nums` that are greater than 10 and whose
first and last digits are both odd (1, 3, 5, 7, 9).

Examples:

```erlang
1> solution:special_filter([15, -73, 14, -15]).
1
2> solution:special_filter([33, -2, -3, 45, 21, 109]).
2
```
""".
-spec special_filter(Nums :: [integer()]) -> non_neg_integer().
special_filter(Nums) ->
    erlang:error(not_implemented).
