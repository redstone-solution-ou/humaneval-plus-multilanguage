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
    erlang:error(not_implemented).
