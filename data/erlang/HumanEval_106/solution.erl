-module(solution).
-export([f/1]).

-doc """
Returns a list of `N` integers. The element at position `I` is the factorial
of `I` if `I` is even, or the sum of the numbers from 1 to `I` otherwise.
Positions start from 1.

The factorial of `I` is the product of the numbers from 1 to `I`
(1 * 2 * ... * I).

Example:

```
1> solution:f(5).
[1,2,6,24,15]
```
""".
-spec f(N :: non_neg_integer()) -> [pos_integer()].
f(N) ->
    build(1, N, 1, 0).

%% Fact and Sum are the factorial of I - 1 and the sum of 1..I - 1.
build(I, N, _Fact, _Sum) when I > N ->
    [];
build(I, N, Fact0, Sum0) ->
    Fact = Fact0 * I,
    Sum = Sum0 + I,
    Value = case I rem 2 of
                0 -> Fact;
                1 -> Sum
            end,
    [Value | build(I + 1, N, Fact, Sum)].
