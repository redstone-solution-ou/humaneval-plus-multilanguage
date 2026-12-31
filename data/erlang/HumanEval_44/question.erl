-module(solution).
-export([change_base/2]).

-doc """
Converts the number `X` to the numerical base `Base`.

Returns the string representation of `X` after the conversion.
Base numbers are less than 10.

## Examples

```erlang
1> solution:change_base(8, 3).
"22"
2> solution:change_base(8, 2).
"1000"
3> solution:change_base(7, 2).
"111"
```
""".
-spec change_base(X :: non_neg_integer(), Base :: 2..9) -> string().
change_base(X, Base) ->
    erlang:error(not_implemented).
