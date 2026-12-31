-module(solution).
-export([derivative/1]).

-doc """
Returns the derivative of a polynomial.

The list holds the coefficients of the polynomial, from the constant term
upwards: `[C0, C1, C2, ...]` represents `C0 + C1 * x + C2 * x^2 + ...`.
The derivative is returned in the same form. An integer coefficient gives
an integer in the result, and a float coefficient gives a float.

## Examples

```erlang
1> solution:derivative([3, 1, 2, 4, 5]).
[1,4,12,20]
2> solution:derivative([1, 2, 3]).
[2,6]
```
""".
-spec derivative([number()]) -> [number()].
derivative([]) ->
    [];
derivative([_Constant | Coefficients]) ->
    derivative(Coefficients, 1).

derivative([], _Power) ->
    [];
derivative([C | Rest], Power) ->
    [Power * C | derivative(Rest, Power + 1)].
