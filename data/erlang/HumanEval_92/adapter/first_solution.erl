-module(solution).
-export([any_int/3]).

-doc """
Takes 3 numbers.

Returns `true` if one of the numbers is equal to the sum of the other two, and
all the numbers are integers. Returns `false` in any other case. A float is
never an integer, even when its fractional part is zero (for example `3.0`).

## Examples

```erlang
1> solution:any_int(5, 2, 7).
true
2> solution:any_int(3, 2, 2).
false
3> solution:any_int(3, -2, 1).
true
4> solution:any_int(3.6, -2.2, 2).
false
```
""".
-spec any_int(X :: number(), Y :: number(), Z :: number()) -> boolean().
any_int(X, Y, Z) ->
    is_integer(X) andalso is_integer(Y) andalso is_integer(Z) andalso
        (X + Y =:= Z orelse X + Z =:= Y orelse Y + Z =:= X).
