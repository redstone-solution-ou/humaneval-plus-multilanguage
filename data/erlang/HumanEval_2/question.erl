-module(solution).
-export([truncate_number/1]).

-doc """
Returns the decimal part of a positive floating point number.

A positive float can be decomposed into an integer part (the largest integer
not greater than the number) and a decimal part (the leftover, always smaller
than 1).

## Examples

```erlang
1> solution:truncate_number(3.5).
0.5
```
""".
-spec truncate_number(Number :: float()) -> float().
truncate_number(Number) ->
    erlang:error(not_implemented).
