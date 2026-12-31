-module(solution).
-export([triangle_area/2]).

-doc """
Returns the area of a triangle, given the length `A` of a side and the
height `H` relative to that side.

## Examples

```erlang
1> solution:triangle_area(5, 3).
7.5
```
""".
-spec triangle_area(A :: number(), H :: number()) -> float().
triangle_area(A, H) ->
    erlang:error(not_implemented).
