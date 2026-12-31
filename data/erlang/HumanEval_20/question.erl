-module(solution).
-export([find_closest_elements/1]).

-doc """
From a supplied list of numbers (of length at least two), select the two that
are the closest to each other and return them in order, as a tuple
`{Smaller, Larger}`.

If several pairs are equally close, return the pair that comes first in the
list: the one whose first element has the lowest position, then the one whose
second element has the lowest position.

## Examples

```
1> solution:find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2]).
{2.0,2.2}
2> solution:find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0]).
{2.0,2.0}
```
""".
-spec find_closest_elements(Numbers :: [float()]) -> {float(), float()}.
find_closest_elements(_Numbers) ->
    erlang:error(not_implemented).
