-module(solution).
-export([triangle_area/3]).

-doc """
Returns the area of the triangle whose sides have the lengths `A`, `B` and `C`,
as a float rounded to 2 decimal places, if the three sides form a valid
triangle. Otherwise returns the integer `-1`.

Three sides make a valid triangle when the sum of any two sides is greater than
the third side.

Examples:

```
1> solution:triangle_area(3, 4, 5).
6.0
2> solution:triangle_area(1, 2, 10).
-1
```
""".
-spec triangle_area(A :: number(), B :: number(), C :: number()) -> float() | -1.
triangle_area(A, B, C) ->
    erlang:error(not_implemented).
