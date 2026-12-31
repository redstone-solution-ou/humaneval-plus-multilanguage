-module(solution).
-export([max_element/1]).

-doc """
Returns the maximum element of a non-empty list of numbers.

## Examples

```
1> solution:max_element([1, 2, 3]).
3
2> solution:max_element([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]).
123
```
""".
-spec max_element([number(), ...]) -> number().
max_element(_List) ->
    erlang:error(not_implemented).
