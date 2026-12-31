-module(solution).
-export([pairs_sum_to_zero/1]).

-doc """
Takes a list of integers and returns `true` if two distinct elements of the
list (elements at different positions) sum to zero, and `false` otherwise.

## Examples

```erlang
1> solution:pairs_sum_to_zero([1, 3, 5, 0]).
false
2> solution:pairs_sum_to_zero([1, 3, -2, 1]).
false
3> solution:pairs_sum_to_zero([1, 2, 3, 7]).
false
4> solution:pairs_sum_to_zero([2, 4, -5, 3, 5, 7]).
true
5> solution:pairs_sum_to_zero([1]).
false
```
""".
-spec pairs_sum_to_zero([integer()]) -> boolean().
pairs_sum_to_zero(Numbers) ->
    erlang:error(not_implemented).
