-module(solution).
-export([get_positive/1]).

-doc """
Returns only the positive numbers in the list, in their original order.

## Examples

```erlang
1> solution:get_positive([-1, 2, -4, 5, 6]).
[2,5,6]
2> solution:get_positive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]).
[5,3,2,3,9,123,1]
```
""".
-spec get_positive([number()]) -> [number()].
get_positive(_Numbers) ->
    erlang:error(not_implemented).
