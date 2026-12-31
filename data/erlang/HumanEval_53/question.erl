-module(solution).
-export([add/2]).

-doc """
Adds two integers `X` and `Y`.

## Examples

```erlang
1> solution:add(2, 3).
5
2> solution:add(5, 7).
12
```
""".
-spec add(X :: integer(), Y :: integer()) -> integer().
add(X, Y) ->
    erlang:error(not_implemented).
