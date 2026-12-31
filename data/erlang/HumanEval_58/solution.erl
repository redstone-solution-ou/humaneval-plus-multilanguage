-module(solution).
-export([common/2]).

-doc """
Returns the sorted list of the unique elements common to both lists.

## Examples

```erlang
1> solution:common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]).
[1,5,653]
2> solution:common([5, 3, 2, 8], [3, 2]).
[2,3]
```
""".
-spec common(L1 :: [integer()], L2 :: [integer()]) -> [integer()].
common(L1, L2) ->
    ordsets:intersection(ordsets:from_list(L1), ordsets:from_list(L2)).
