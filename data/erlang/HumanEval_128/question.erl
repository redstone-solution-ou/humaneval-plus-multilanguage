-module(solution).
-export([prod_signs/1]).

-doc """
Returns the sum of the magnitudes of the integers in `Numbers`, multiplied by
the product of the signs of all the integers. The sign of an integer is
1, -1 or 0.

Returns `undefined` for an empty list.

Examples:

```
1> solution:prod_signs([1, 2, 2, -4]).
-9
2> solution:prod_signs([0, 1]).
0
3> solution:prod_signs([]).
undefined
```
""".
-spec prod_signs([integer()]) -> integer() | undefined.
prod_signs(Numbers) ->
    erlang:error(not_implemented).
