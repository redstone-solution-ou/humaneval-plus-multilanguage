-module(solution).
-export([order_by_points/1]).

-doc """
Sorts the given list of integers in ascending order according to the
sum of their digits.

Note: if there are several items with similar sum of their digits,
order them based on their index in the original list.

For example:

```erlang
1> solution:order_by_points([1, 11, -1, -11, -12]).
[-1,-11,1,-12,11]
2> solution:order_by_points([]).
[]
```
""".
-spec order_by_points(Nums :: [integer()]) -> [integer()].
order_by_points(Nums) ->
    erlang:error(not_implemented).
