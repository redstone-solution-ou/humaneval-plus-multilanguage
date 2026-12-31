-module(solution).
-export([prod_signs/1]).

-doc """
Returns the sum of the magnitudes of the integers in `Numbers`, multiplied by
the product of the signs of all the integers. The sign of an integer is
1, -1 or 0.

Returns `undefined` for an empty list.

Examples:

```
1> solution:prod_signs([1, 2, 2, -4]).
-9
2> solution:prod_signs([0, 1]).
0
3> solution:prod_signs([]).
undefined
```
""".
-spec prod_signs([integer()]) -> integer() | undefined.
prod_signs(Numbers) ->
    case Numbers of
        [] ->
            undefined;
        _ ->
            {Sum, Sign} = lists:foldl(
                fun(N, {SumAcc, SignAcc}) ->
                    {SumAcc + abs(N), SignAcc * sign(N)}
                end,
                {0, 1},
                Numbers
            ),
            Sum * Sign
    end.

-spec sign(integer()) -> -1 | 0 | 1.
sign(N) when N > 0 -> 1;
sign(N) when N < 0 -> -1;
sign(0) -> 0.
