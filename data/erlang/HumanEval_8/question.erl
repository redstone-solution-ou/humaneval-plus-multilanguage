-module(solution).
-export([sum_product/1]).

-doc """
For a given list of integers, returns a tuple `{Sum, Product}` with the sum
and the product of all the integers in the list.

The sum of an empty list is 0, and the product of an empty list is 1.

## Examples

```erlang
1> solution:sum_product([]).
{0,1}
2> solution:sum_product([1, 2, 3, 4]).
{10,24}
```
""".
-spec sum_product(Numbers :: [integer()]) -> {Sum :: integer(), Product :: integer()}.
sum_product(Numbers) ->
    erlang:error(not_implemented).
