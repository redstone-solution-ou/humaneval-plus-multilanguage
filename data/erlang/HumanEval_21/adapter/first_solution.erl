-module(solution).
-export([rescale_to_unit/1]).

-doc """
Applies a linear transform to a list of numbers (of at least two elements),
such that the smallest number becomes 0.0 and the largest becomes 1.0.

## Examples

```
1> solution:rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0]).
[0.0,0.25,0.5,0.75,1.0]
```
""".
-spec rescale_to_unit(Numbers :: [float()]) -> [float()].
rescale_to_unit(Numbers) ->
    Min = lists:min(Numbers),
    Range = lists:max(Numbers) - Min,
    [(X - Min) / Range || X <- Numbers].
