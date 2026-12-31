-module(solution).
-export([compare_one/2]).

-doc """
Takes two real numbers, each given as an integer, a float, or a string
representing a real number, and returns the larger argument, unchanged and in
its given type.

Returns the atom `none` if the values are equal.

The values are compared as double-precision floats.

Note: if a real number is represented as a string, the decimal separator might
be `.` or `,`.

## Examples

```erlang
1> solution:compare_one(1, 2.5).
2.5
2> solution:compare_one(1, "2,3").
"2,3"
3> solution:compare_one("5,1", "6").
"6"
4> solution:compare_one("1", 1).
none
```
""".
-spec compare_one(number() | string(), number() | string()) -> number() | string() | none.
compare_one(A, B) ->
    X = to_float(A),
    Y = to_float(B),
    if
        X > Y -> A;
        X < Y -> B;
        true -> none
    end.

%% Converts a number, or a string representing a number, to a float.
-spec to_float(number() | string()) -> float().
to_float(Value) when is_number(Value) ->
    float(Value);
to_float(Value) ->
    Text = [normalize(Char) || Char <- string:trim(Value)],
    {Mantissa, Exponent} = split(Text, "e"),
    {Whole, Fraction} = split(Mantissa, "."),
    list_to_float(pad_whole(Whole) ++ "." ++ pad(Fraction) ++ "e" ++ pad(Exponent)).

normalize($,) -> $.;
normalize($E) -> $e;
normalize(Char) -> Char.

%% Splits at the first separator; the second part is empty if there is none.
split(Text, Separator) ->
    case string:split(Text, Separator) of
        [Left, Right] -> {Left, Right};
        [Left] -> {Left, ""}
    end.

%% list_to_float/1 needs a digit on each side of the point.
pad_whole([Sign | Digits]) when Sign =:= $-; Sign =:= $+ ->
    [Sign | pad(Digits)];
pad_whole(Digits) ->
    pad(Digits).

pad("") -> "0";
pad(Digits) -> Digits.
