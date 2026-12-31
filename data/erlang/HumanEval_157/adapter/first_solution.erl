-module(solution).
-export([right_angle_triangle/3]).

-doc """
Given the lengths of the three sides of a triangle, returns `true` if the
three sides form a right-angled triangle, `false` otherwise.

A right-angled triangle is a triangle in which one angle is a right angle,
that is, 90 degrees. Any of the three sides can be the hypotenuse.

Examples:

```
1> solution:right_angle_triangle(3, 4, 5).
true
2> solution:right_angle_triangle(1, 2, 3).
false
```
""".
-spec right_angle_triangle(A :: number(), B :: number(), C :: number()) -> boolean().
right_angle_triangle(A, B, C) ->
    A2 = A * A,
    B2 = B * B,
    C2 = C * C,
    A2 == B2 + C2 orelse B2 == A2 + C2 orelse C2 == A2 + B2.
