-module(solution).
-export([incr_list/1]).

-doc """
Returns the list `Numbers` with each element incremented by 1.

Integers stay integers and floats stay floats.

## Examples

```erlang
1> solution:incr_list([1, 2, 3]).
[2,3,4]
2> solution:incr_list([5, 3, 5, 2, 3, 3, 9, 0, 123]).
[6,4,6,3,4,4,10,1,124]
```
""".
-spec incr_list(Numbers :: [number()]) -> [number()].
incr_list(Numbers) ->
    erlang:error(not_implemented).
