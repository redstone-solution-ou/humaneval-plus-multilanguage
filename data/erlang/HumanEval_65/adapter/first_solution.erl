-module(solution).
-export([circular_shift/2]).

-doc """
Circularly shifts the decimal digits of the integer `X` to the right by
`Shift` positions, and returns the result as a string.

If `Shift` is greater than the number of digits, returns the digits reversed.

## Examples

```erlang
1> solution:circular_shift(12, 1).
"21"
2> solution:circular_shift(12, 2).
"12"
```
""".
-spec circular_shift(X :: non_neg_integer(), Shift :: non_neg_integer()) -> string().
circular_shift(X, Shift) ->
    Digits = integer_to_list(X),
    Length = length(Digits),
    case Shift > Length of
        true ->
            lists:reverse(Digits);
        false ->
            {Front, Back} = lists:split(Length - Shift, Digits),
            Back ++ Front
    end.
