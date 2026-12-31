-module(solution).
-export([is_simple_power/2]).

-doc """
Returns `true` if the integer `X` is a simple power of `N`, and `false`
otherwise.

`X` is a simple power of `N` if `X` equals `N` raised to some non-negative
integer exponent. Both arguments can be any integer, including zero, negative
integers and integers of arbitrary size. Any `N` raised to the exponent 0 is 1.

Examples:

```
1> solution:is_simple_power(1, 4).
true
2> solution:is_simple_power(2, 2).
true
3> solution:is_simple_power(8, 2).
true
4> solution:is_simple_power(3, 2).
false
5> solution:is_simple_power(3, 1).
false
6> solution:is_simple_power(5, 3).
false
```
""".
-spec is_simple_power(X :: integer(), N :: integer()) -> boolean().
is_simple_power(X, N) ->
    case abs(N) =< 1 of
        true ->
            %% The powers of 0, 1 and -1 are only 1 and N itself.
            X =:= 1 orelse X =:= N;
        false ->
            is_power(X, N, 1)
    end.

%% Multiplies Power by N until it reaches or passes X in absolute value.
is_power(X, _N, X) ->
    true;
is_power(X, N, Power) when abs(Power) < abs(X) ->
    is_power(X, N, Power * N);
is_power(_X, _N, _Power) ->
    false.
