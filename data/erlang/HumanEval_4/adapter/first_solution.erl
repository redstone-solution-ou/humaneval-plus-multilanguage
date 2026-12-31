-module(solution).
-export([mean_absolute_deviation/1]).

-doc """
For a given list of input numbers, calculate the Mean Absolute Deviation
around the mean of this dataset.

Mean Absolute Deviation is the average absolute difference between each
element and a centerpoint (the mean in this case):

    MAD = average | x - x_mean |

## Examples

```
1> solution:mean_absolute_deviation([1.0, 2.0, 3.0, 4.0]).
1.0
```
""".
-spec mean_absolute_deviation(Numbers :: [float()]) -> float().
mean_absolute_deviation(Numbers) ->
    Mean = mean(Numbers),
    mean([abs(X - Mean) || X <- Numbers]).

-spec mean([float()]) -> float().
mean(Numbers) ->
    lists:sum(Numbers) / length(Numbers).
